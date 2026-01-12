import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/weekend_task.dart';
import '../../data/models/stock_item.dart';
import '../../data/repositories/task_repository.dart';
import '../../data/repositories/stock_repository.dart';
import '../../shared/providers/app_providers.dart';

/// タスク編集画面の状態
class TaskEditState {
  final WeekendTask? task;
  final List<StockItem> stocks;
  final bool isLoading;
  final bool isSaving;
  final String? error;

  const TaskEditState({
    this.task,
    this.stocks = const [],
    this.isLoading = false,
    this.isSaving = false,
    this.error,
  });

  bool get isEditing => task != null;

  TaskEditState copyWith({
    WeekendTask? task,
    List<StockItem>? stocks,
    bool? isLoading,
    bool? isSaving,
    String? error,
  }) {
    return TaskEditState(
      task: task ?? this.task,
      stocks: stocks ?? this.stocks,
      isLoading: isLoading ?? this.isLoading,
      isSaving: isSaving ?? this.isSaving,
      error: error,
    );
  }
}

/// タスク編集画面のNotifier
class TaskEditNotifier extends StateNotifier<TaskEditState> {
  final TaskRepository _taskRepository;
  final StockRepository _stockRepository;
  final String? taskId;

  TaskEditNotifier(
    this._taskRepository,
    this._stockRepository,
    this.taskId,
  ) : super(const TaskEditState()) {
    _loadData();
  }

  Future<void> _loadData() async {
    try {
      state = state.copyWith(isLoading: true, error: null);

      WeekendTask? task;
      if (taskId != null) {
        task = await _taskRepository.getTaskById(taskId!);
      }

      final stocks = await _stockRepository.getAllStock();

      state = state.copyWith(
        task: task,
        stocks: stocks,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
    }
  }

  /// タスクを保存
  Future<bool> saveTask({
    required String title,
    String? memo,
  }) async {
    try {
      state = state.copyWith(isSaving: true, error: null);

      if (state.isEditing && state.task != null) {
        // 更新
        final updatedTask = state.task!.copyWith(
          title: title,
          memo: memo,
        );
        await _taskRepository.updateTask(updatedTask);
      } else {
        // 新規作成
        await _taskRepository.addTask(title: title, memo: memo);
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

  /// タスクを削除
  Future<bool> deleteTask() async {
    if (state.task == null) return false;

    try {
      state = state.copyWith(isSaving: true, error: null);
      await _taskRepository.deleteTask(state.task!.id);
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

/// タスク編集画面のプロバイダーファミリー
final taskEditProvider = StateNotifierProvider.family<TaskEditNotifier, TaskEditState, String?>(
  (ref, taskId) {
    final taskRepository = ref.watch(taskRepositoryProvider);
    final stockRepository = ref.watch(stockRepositoryProvider);
    return TaskEditNotifier(taskRepository, stockRepository, taskId);
  },
);
