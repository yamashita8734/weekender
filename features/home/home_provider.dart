import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/weekend_task.dart';
import '../../data/models/stock_item.dart';
import '../../data/repositories/task_repository.dart';
import '../../data/repositories/stock_repository.dart';
import '../../data/repositories/summary_repository.dart';
import '../../shared/providers/app_providers.dart';
import '../../core/utils/date_utils.dart' as app_date;

/// ホーム画面の状態
class HomeState {
  final List<WeekendTask> tasks;
  final List<StockItem> stocks;
  final bool isWeekend;
  final int daysUntilWeekend;
  final String weekendDateRange;
  final bool hasReviewed;
  final bool isLoading;
  final String? error;

  const HomeState({
    this.tasks = const [],
    this.stocks = const [],
    this.isWeekend = false,
    this.daysUntilWeekend = 0,
    this.weekendDateRange = '',
    this.hasReviewed = false,
    this.isLoading = true,
    this.error,
  });

  /// 完了タスク数
  int get completedCount => tasks.where((t) => t.isCompleted).length;

  /// 総タスク数
  int get totalCount => tasks.length;

  /// タスクがあるかどうか
  bool get hasTasks => tasks.isNotEmpty;

  /// ストックがあるかどうか
  bool get hasStocks => stocks.isNotEmpty;

  HomeState copyWith({
    List<WeekendTask>? tasks,
    List<StockItem>? stocks,
    bool? isWeekend,
    int? daysUntilWeekend,
    String? weekendDateRange,
    bool? hasReviewed,
    bool? isLoading,
    String? error,
  }) {
    return HomeState(
      tasks: tasks ?? this.tasks,
      stocks: stocks ?? this.stocks,
      isWeekend: isWeekend ?? this.isWeekend,
      daysUntilWeekend: daysUntilWeekend ?? this.daysUntilWeekend,
      weekendDateRange: weekendDateRange ?? this.weekendDateRange,
      hasReviewed: hasReviewed ?? this.hasReviewed,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }
}

/// ホーム画面のNotifier
class HomeNotifier extends StateNotifier<HomeState> {
  final TaskRepository _taskRepository;
  final StockRepository _stockRepository;
  final SummaryRepository _summaryRepository;

  HomeNotifier(
    this._taskRepository,
    this._stockRepository,
    this._summaryRepository,
  ) : super(const HomeState()) {
    loadData();
  }

  /// データを読み込み
  Future<void> loadData() async {
    try {
      state = state.copyWith(isLoading: true, error: null);

      final tasks = await _taskRepository.getThisWeekendTasks();
      final stocks = await _stockRepository.getAllStock();
      final hasReviewed = await _summaryRepository.hasThisWeekendSummary();

      final isWeekend = app_date.DateUtils.isWeekend();
      final daysUntilWeekend = app_date.DateUtils.daysUntilWeekend();
      final saturday = app_date.DateUtils.getThisWeekendSaturday();
      final weekendDateRange = app_date.DateUtils.formatWeekendDateRange(saturday);

      state = state.copyWith(
        tasks: tasks,
        stocks: stocks,
        isWeekend: isWeekend,
        daysUntilWeekend: daysUntilWeekend,
        weekendDateRange: weekendDateRange,
        hasReviewed: hasReviewed,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
    }
  }

  /// タスクの完了状態をトグル
  Future<void> toggleTaskCompletion(String taskId) async {
    try {
      await _taskRepository.toggleTaskCompletion(taskId);
      await loadData();
    } catch (e) {
      state = state.copyWith(error: e.toString());
    }
  }

  /// タスクを追加
  Future<void> addTask(String title, {String? memo}) async {
    try {
      await _taskRepository.addTask(title: title, memo: memo);
      await loadData();
    } catch (e) {
      state = state.copyWith(error: e.toString());
    }
  }

  /// タスクを削除
  Future<void> deleteTask(String taskId) async {
    try {
      await _taskRepository.deleteTask(taskId);
      await loadData();
    } catch (e) {
      state = state.copyWith(error: e.toString());
    }
  }

  /// ストックからタスクを追加
  Future<void> addTaskFromStock(StockItem stock) async {
    try {
      await _taskRepository.addTask(title: stock.title);
      await loadData();
    } catch (e) {
      state = state.copyWith(error: e.toString());
    }
  }

  /// データをリロード
  Future<void> refresh() async {
    await loadData();
  }
}

/// ホーム画面のプロバイダー
final homeProvider = StateNotifierProvider<HomeNotifier, HomeState>((ref) {
  final taskRepository = ref.watch(taskRepositoryProvider);
  final stockRepository = ref.watch(stockRepositoryProvider);
  final summaryRepository = ref.watch(summaryRepositoryProvider);

  return HomeNotifier(taskRepository, stockRepository, summaryRepository);
});
