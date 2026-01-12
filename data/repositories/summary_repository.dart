import 'package:hive/hive.dart';
import 'package:uuid/uuid.dart';
import '../models/weekend_summary.dart';
import '../models/weekend_task.dart';
import '../models/mood.dart';
import '../../core/constants/app_constants.dart';
import '../../core/utils/date_utils.dart' as app_date;

/// サマリーリポジトリ
class SummaryRepository {
  static const _uuid = Uuid();
  
  Box<WeekendSummary>? _box;

  /// Boxを取得
  Future<Box<WeekendSummary>> get box async {
    _box ??= await Hive.openBox<WeekendSummary>(AppConstants.summaryBoxName);
    return _box!;
  }

  /// 全サマリーを取得（新しい順）
  Future<List<WeekendSummary>> getAllSummaries() async {
    final summaryBox = await box;
    
    return summaryBox.values.toList()
      ..sort((a, b) => b.weekendDate.compareTo(a.weekendDate));
  }

  /// 今週末のサマリーを取得
  Future<WeekendSummary?> getThisWeekendSummary() async {
    final summaryBox = await box;
    final saturday = app_date.DateUtils.getThisWeekendSaturday();
    
    try {
      return summaryBox.values.firstWhere(
        (s) => app_date.DateUtils.isSameDay(s.weekendDate, saturday),
      );
    } catch (e) {
      return null;
    }
  }

  /// 特定の週末のサマリーを取得
  Future<WeekendSummary?> getSummaryByWeekend(DateTime weekendDate) async {
    final summaryBox = await box;
    
    try {
      return summaryBox.values.firstWhere(
        (s) => app_date.DateUtils.isSameDay(s.weekendDate, weekendDate),
      );
    } catch (e) {
      return null;
    }
  }

  /// サマリーを作成
  Future<WeekendSummary> createSummary({
    required List<WeekendTask> tasks,
    required Mood mood,
    String? comment,
    DateTime? weekendDate,
  }) async {
    final summaryBox = await box;
    final saturday = weekendDate ?? app_date.DateUtils.getThisWeekendSaturday();
    
    // 既存のサマリーがあれば削除
    final existing = await getSummaryByWeekend(saturday);
    if (existing != null) {
      await summaryBox.delete(existing.id);
    }
    
    final completedTasks = tasks.where((t) => t.isCompleted).toList();
    
    final summary = WeekendSummary(
      id: _uuid.v4(),
      weekendDate: saturday,
      totalTasks: tasks.length,
      completedTasks: completedTasks.length,
      mood: mood,
      comment: comment,
      taskTitles: tasks.map((t) => t.title).toList(),
      completedTaskTitles: completedTasks.map((t) => t.title).toList(),
      createdAt: DateTime.now(),
    );
    
    await summaryBox.put(summary.id, summary);
    return summary;
  }

  /// サマリーを更新
  Future<void> updateSummary(WeekendSummary summary) async {
    final summaryBox = await box;
    await summaryBox.put(summary.id, summary);
  }

  /// サマリーを削除
  Future<void> deleteSummary(String summaryId) async {
    final summaryBox = await box;
    await summaryBox.delete(summaryId);
  }

  /// IDでサマリーを取得
  Future<WeekendSummary?> getSummaryById(String summaryId) async {
    final summaryBox = await box;
    return summaryBox.get(summaryId);
  }

  /// サマリー数を取得
  Future<int> getSummaryCount() async {
    final summaryBox = await box;
    return summaryBox.length;
  }

  /// 今週末のサマリーが存在するかどうか
  Future<bool> hasThisWeekendSummary() async {
    final summary = await getThisWeekendSummary();
    return summary != null;
  }

  /// すべてのサマリーを削除
  Future<void> deleteAllSummaries() async {
    final summaryBox = await box;
    await summaryBox.clear();
  }

  /// Boxを閉じる
  Future<void> close() async {
    await _box?.close();
    _box = null;
  }
}
