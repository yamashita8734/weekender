import 'package:hive/hive.dart';
import 'mood.dart';

part 'weekend_summary.g.dart';

/// 週末サマリー（履歴用）
@HiveType(typeId: 2)
class WeekendSummary extends HiveObject {
  /// ユニークID
  @HiveField(0)
  final String id;

  /// 週末日（土曜日基準）
  @HiveField(1)
  final DateTime weekendDate;

  /// 総タスク数
  @HiveField(2)
  final int totalTasks;

  /// 完了タスク数
  @HiveField(3)
  final int completedTasks;

  /// 気分
  @HiveField(4)
  final Mood mood;

  /// 一言コメント（任意）
  @HiveField(5)
  final String? comment;

  /// タスクタイトルリスト（履歴詳細表示用）
  @HiveField(6)
  final List<String> taskTitles;

  /// 完了タスクタイトルリスト
  @HiveField(7)
  final List<String> completedTaskTitles;

  /// 作成日時
  @HiveField(8)
  final DateTime createdAt;

  WeekendSummary({
    required this.id,
    required this.weekendDate,
    required this.totalTasks,
    required this.completedTasks,
    required this.mood,
    this.comment,
    required this.taskTitles,
    required this.completedTaskTitles,
    required this.createdAt,
  });

  /// 達成率（0.0 ~ 1.0）
  double get achievementRate =>
      totalTasks > 0 ? completedTasks / totalTasks : 0;

  /// 達成率（パーセント表示用）
  int get achievementPercentage => (achievementRate * 100).round();

  /// 未完了タスクタイトルリスト
  List<String> get incompletedTaskTitles =>
      taskTitles.where((t) => !completedTaskTitles.contains(t)).toList();

  /// コピーして新しいインスタンスを作成
  WeekendSummary copyWith({
    String? id,
    DateTime? weekendDate,
    int? totalTasks,
    int? completedTasks,
    Mood? mood,
    String? comment,
    List<String>? taskTitles,
    List<String>? completedTaskTitles,
    DateTime? createdAt,
  }) {
    return WeekendSummary(
      id: id ?? this.id,
      weekendDate: weekendDate ?? this.weekendDate,
      totalTasks: totalTasks ?? this.totalTasks,
      completedTasks: completedTasks ?? this.completedTasks,
      mood: mood ?? this.mood,
      comment: comment ?? this.comment,
      taskTitles: taskTitles ?? this.taskTitles,
      completedTaskTitles: completedTaskTitles ?? this.completedTaskTitles,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  String toString() {
    return 'WeekendSummary(id: $id, weekendDate: $weekendDate, '
        'completed: $completedTasks/$totalTasks, mood: $mood)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is WeekendSummary && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}
