import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/repositories/task_repository.dart';
import '../../data/repositories/stock_repository.dart';
import '../../data/repositories/summary_repository.dart';
import '../../data/repositories/settings_repository.dart';

/// タスクリポジトリのプロバイダー
final taskRepositoryProvider = Provider<TaskRepository>((ref) {
  return TaskRepository();
});

/// ストックリポジトリのプロバイダー
final stockRepositoryProvider = Provider<StockRepository>((ref) {
  return StockRepository();
});

/// サマリーリポジトリのプロバイダー
final summaryRepositoryProvider = Provider<SummaryRepository>((ref) {
  return SummaryRepository();
});

/// 設定リポジトリのプロバイダー
final settingsRepositoryProvider = Provider<SettingsRepository>((ref) {
  return SettingsRepository();
});
