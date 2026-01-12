import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/stock_item.dart';
import '../../data/repositories/stock_repository.dart';
import '../../data/repositories/task_repository.dart';
import '../../shared/providers/app_providers.dart';

/// ストック画面の状態
class StockState {
  final List<StockItem> stocks;
  final bool isLoading;
  final String? error;

  const StockState({
    this.stocks = const [],
    this.isLoading = true,
    this.error,
  });

  bool get hasStocks => stocks.isNotEmpty;

  StockState copyWith({
    List<StockItem>? stocks,
    bool? isLoading,
    String? error,
  }) {
    return StockState(
      stocks: stocks ?? this.stocks,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }
}

/// ストック画面のNotifier
class StockNotifier extends StateNotifier<StockState> {
  final StockRepository _stockRepository;
  final TaskRepository _taskRepository;

  StockNotifier(this._stockRepository, this._taskRepository)
      : super(const StockState()) {
    loadData();
  }

  /// データを読み込み
  Future<void> loadData() async {
    try {
      state = state.copyWith(isLoading: true, error: null);
      final stocks = await _stockRepository.getAllStock();
      state = state.copyWith(stocks: stocks, isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  /// ストックを追加
  Future<void> addStock(String title) async {
    try {
      await _stockRepository.addStock(title);
      await loadData();
    } catch (e) {
      state = state.copyWith(error: e.toString());
    }
  }

  /// ストックを削除
  Future<void> deleteStock(String stockId) async {
    try {
      await _stockRepository.deleteStock(stockId);
      await loadData();
    } catch (e) {
      state = state.copyWith(error: e.toString());
    }
  }

  /// ストックからタスクを追加
  Future<void> addTaskFromStock(StockItem stock) async {
    try {
      await _taskRepository.addTask(title: stock.title);
    } catch (e) {
      state = state.copyWith(error: e.toString());
    }
  }

  /// リフレッシュ
  Future<void> refresh() async {
    await loadData();
  }
}

/// ストック画面のプロバイダー
final stockProvider = StateNotifierProvider<StockNotifier, StockState>((ref) {
  final stockRepository = ref.watch(stockRepositoryProvider);
  final taskRepository = ref.watch(taskRepositoryProvider);
  return StockNotifier(stockRepository, taskRepository);
});
