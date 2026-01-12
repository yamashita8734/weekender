import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/weekend_task.dart';
import '../../data/models/weekend_summary.dart';
import '../../data/models/mood.dart';
import '../../data/repositories/task_repository.dart';
import '../../data/repositories/summary_repository.dart';
import '../../shared/providers/app_providers.dart';

/// 振り返りモーダルの状態
class ReviewState {
  final List<WeekendTask> tasks;
  final Mood? selectedMood;
  final String comment;
  final Set<String> carryOverTaskIds;
  final bool isLoading;
  final bool isSaving;
  final String? error;

  const ReviewState({
    this.tasks = const [],
    this.selectedMood,
    this.comment = '',
    this.carryOverTaskIds = const {},
    this.isLoading = true,
    this.isSaving = false,
    this.error,
  });

  /// 完了タスク
  List<WeekendTask> get completedTasks =>
      tasks.where((t) => t.isCompleted).toList();

  /// 未完了タスク
  List<WeekendTask> get incompleteTasks =>
      tasks.where((t) => !t.isCompleted).toList();

  /// 完了数
  int get completedCount => completedTasks.length;

  /// 総数
  int get totalCount => tasks.length;

  /// 達成率（0.0〜1.0）
  double get achievementRate =>
      totalCount > 0 ? completedCount / totalCount : 0;

  /// 達成率（パーセント）
  int get achievementPercentage => (achievementRate * 100).round();

  /// 保存可能かどうか
  bool get canSave => selectedMood != null;

  ReviewState copyWith({
    List<WeekendTask>? tasks,
    Mood? selectedMood,
    String? comment,
    Set<String>? carryOverTaskIds,
    bool? isLoading,
    bool? isSaving,
    String? error,
  }) {
    return ReviewState(
      tasks: tasks ?? this.tasks,
      selectedMood: selectedMood ?? this.selectedMood,
      comment: comment ?? this.comment,
      carryOverTaskIds: carryOverTaskIds ?? this.carryOverTaskIds,
      isLoading: isLoading ?? this.isLoading,
      isSaving: isSaving ?? this.isSaving,
      error: error,
    );
  }
}

/// 振り返りモーダルのNotifier
class ReviewNotifier extends StateNotifier<ReviewState> {
  final TaskRepository _taskRepository;
  final SummaryRepository _summaryRepository;

  ReviewNotifier(this._taskRepository, this._summaryRepository)
      : super(const ReviewState()) {
    _loadData();
  }

  Future<void> _loadData() async {
    try {
      state = state.copyWith(isLoading: true, error: null);

      final tasks = await _taskRepository.getThisWeekendTasks();
      
      // 未完了タスクはデフォルトで持ち越し選択
      final incompleteIds = tasks
          .where((t) => !t.isCompleted)
          .map((t) => t.id)
          .toSet();

      state = state.copyWith(
        tasks: tasks,
        carryOverTaskIds: incompleteIds,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
    }
  }

  /// 気分を選択
  void selectMood(Mood mood) {
    state = state.copyWith(selectedMood: mood);
  }

  /// コメントを更新
  void updateComment(String comment) {
    state = state.copyWith(comment: comment);
  }

  /// 持ち越しタスクをトグル
  void toggleCarryOver(String taskId) {
    final newSet = Set<String>.from(state.carryOverTaskIds);
    if (newSet.contains(taskId)) {
      newSet.remove(taskId);
    } else {
      newSet.add(taskId);
    }
    state = state.copyWith(carryOverTaskIds: newSet);
  }

  /// 振り返りを完了
  Future<bool> complete() async {
    if (!state.canSave) return false;

    try {
      state = state.copyWith(isSaving: true, error: null);

      // サマリーを作成
      await _summaryRepository.createSummary(
        tasks: state.tasks,
        mood: state.selectedMood!,
        comment: state.comment.isNotEmpty ? state.comment : null,
      );

      // 持ち越しタスクを来週に追加
      final tasksToCarryOver = state.incompleteTasks
          .where((t) => state.carryOverTaskIds.contains(t.id))
          .toList();

      if (tasksToCarryOver.isNotEmpty) {
        await _taskRepository.carryOverTasks(tasksToCarryOver);
      }

      state = state.copyWith(isSaving: false);
      return true;
    } catch (e) {
      state = state.copyWith(
        isSaving: false,
        error: e.toString(),
      );
      return false;
    }
  }
}

/// 振り返りモーダルのプロバイダー
final reviewProvider = StateNotifierProvider<ReviewNotifier, ReviewState>((ref) {
  final taskRepository = ref.watch(taskRepositoryProvider);
  final summaryRepository = ref.watch(summaryRepositoryProvider);
  return ReviewNotifier(taskRepository, summaryRepository);
});
