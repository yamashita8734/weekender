import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/weekend_summary.dart';
import '../../data/repositories/summary_repository.dart';
import '../../shared/providers/app_providers.dart';

/// 履歴画面の状態
class HistoryState {
  final List<WeekendSummary> summaries;
  final bool isLoading;
  final String? error;

  const HistoryState({
    this.summaries = const [],
    this.isLoading = true,
    this.error,
  });

  bool get hasSummaries => summaries.isNotEmpty;

  HistoryState copyWith({
    List<WeekendSummary>? summaries,
    bool? isLoading,
    String? error,
  }) {
    return HistoryState(
      summaries: summaries ?? this.summaries,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }
}

/// 履歴画面のNotifier
class HistoryNotifier extends StateNotifier<HistoryState> {
  final SummaryRepository _summaryRepository;

  HistoryNotifier(this._summaryRepository) : super(const HistoryState()) {
    loadData();
  }

  /// データを読み込み
  Future<void> loadData() async {
    try {
      state = state.copyWith(isLoading: true, error: null);
      final summaries = await _summaryRepository.getAllSummaries();
      state = state.copyWith(summaries: summaries, isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  /// サマリーを削除
  Future<void> deleteSummary(String summaryId) async {
    try {
      await _summaryRepository.deleteSummary(summaryId);
      await loadData();
    } catch (e) {
      state = state.copyWith(error: e.toString());
    }
  }

  /// リフレッシュ
  Future<void> refresh() async {
    await loadData();
  }
}

/// 履歴画面のプロバイダー
final historyProvider =
    StateNotifierProvider<HistoryNotifier, HistoryState>((ref) {
  final summaryRepository = ref.watch(summaryRepositoryProvider);
  return HistoryNotifier(summaryRepository);
});
