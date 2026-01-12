import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/app_settings.dart';
import '../../data/repositories/settings_repository.dart';
import '../../data/repositories/task_repository.dart';
import '../../data/repositories/stock_repository.dart';
import '../../data/repositories/summary_repository.dart';
import '../../shared/providers/app_providers.dart';

/// 設定画面の状態
class SettingsState {
  final AppSettings settings;
  final bool isLoading;
  final bool isSaving;
  final String? error;

  const SettingsState({
    required this.settings,
    this.isLoading = true,
    this.isSaving = false,
    this.error,
  });

  SettingsState copyWith({
    AppSettings? settings,
    bool? isLoading,
    bool? isSaving,
    String? error,
  }) {
    return SettingsState(
      settings: settings ?? this.settings,
      isLoading: isLoading ?? this.isLoading,
      isSaving: isSaving ?? this.isSaving,
      error: error,
    );
  }
}

/// 設定画面のNotifier
class SettingsNotifier extends StateNotifier<SettingsState> {
  final SettingsRepository _settingsRepository;
  final TaskRepository _taskRepository;
  final StockRepository _stockRepository;
  final SummaryRepository _summaryRepository;

  SettingsNotifier(
    this._settingsRepository,
    this._taskRepository,
    this._stockRepository,
    this._summaryRepository,
  ) : super(SettingsState(settings: AppSettings.defaults())) {
    _loadData();
  }

  Future<void> _loadData() async {
    try {
      state = state.copyWith(isLoading: true, error: null);
      final settings = await _settingsRepository.getSettings();
      state = state.copyWith(settings: settings, isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  /// 金曜通知の有効/無効を切り替え
  Future<void> toggleFridayNotification(bool enabled) async {
    try {
      state = state.copyWith(isSaving: true);
      final settings = await _settingsRepository.updateFridayNotificationEnabled(enabled);
      state = state.copyWith(settings: settings, isSaving: false);
    } catch (e) {
      state = state.copyWith(isSaving: false, error: e.toString());
    }
  }

  /// 金曜通知の時刻を更新
  Future<void> updateFridayNotificationTime(int hour, int minute) async {
    try {
      state = state.copyWith(isSaving: true);
      final settings = await _settingsRepository.updateFridayNotificationTime(hour, minute);
      state = state.copyWith(settings: settings, isSaving: false);
    } catch (e) {
      state = state.copyWith(isSaving: false, error: e.toString());
    }
  }

  /// 日曜通知の有効/無効を切り替え
  Future<void> toggleSundayNotification(bool enabled) async {
    try {
      state = state.copyWith(isSaving: true);
      final settings = await _settingsRepository.updateSundayNotificationEnabled(enabled);
      state = state.copyWith(settings: settings, isSaving: false);
    } catch (e) {
      state = state.copyWith(isSaving: false, error: e.toString());
    }
  }

  /// 日曜通知の時刻を更新
  Future<void> updateSundayNotificationTime(int hour, int minute) async {
    try {
      state = state.copyWith(isSaving: true);
      final settings = await _settingsRepository.updateSundayNotificationTime(hour, minute);
      state = state.copyWith(settings: settings, isSaving: false);
    } catch (e) {
      state = state.copyWith(isSaving: false, error: e.toString());
    }
  }

  /// すべてのデータを削除
  Future<bool> deleteAllData() async {
    try {
      state = state.copyWith(isSaving: true);
      await _taskRepository.deleteAllTasks();
      await _stockRepository.deleteAllStock();
      await _summaryRepository.deleteAllSummaries();
      state = state.copyWith(isSaving: false);
      return true;
    } catch (e) {
      state = state.copyWith(isSaving: false, error: e.toString());
      return false;
    }
  }

  /// リフレッシュ
  Future<void> refresh() async {
    await _loadData();
  }
}

/// 設定画面のプロバイダー
final settingsProvider =
    StateNotifierProvider<SettingsNotifier, SettingsState>((ref) {
  final settingsRepository = ref.watch(settingsRepositoryProvider);
  final taskRepository = ref.watch(taskRepositoryProvider);
  final stockRepository = ref.watch(stockRepositoryProvider);
  final summaryRepository = ref.watch(summaryRepositoryProvider);
  return SettingsNotifier(
    settingsRepository,
    taskRepository,
    stockRepository,
    summaryRepository,
  );
});
