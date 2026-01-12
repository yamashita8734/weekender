import 'package:hive/hive.dart';

part 'weekend_task.g.dart';

/// 週末タスク
@HiveType(typeId: 0)
class WeekendTask extends HiveObject {
  /// ユニークID
  @HiveField(0)
  final String id;

  /// タスクタイトル
  @HiveField(1)
  String title;

  /// メモ（任意）
  @HiveField(2)
  String? memo;

  /// 完了フラグ
  @HiveField(3)
  bool isCompleted;

  /// 作成日時
  @HiveField(4)
  final DateTime createdAt;

  /// 週末日（土曜日基準）
  @HiveField(5)
  final DateTime weekendDate;

  WeekendTask({
    required this.id,
    required this.title,
    this.memo,
    this.isCompleted = false,
    required this.createdAt,
    required this.weekendDate,
  });

  /// タスクをコピーして新しいインスタンスを作成
  WeekendTask copyWith({
    String? id,
    String? title,
    String? memo,
    bool? isCompleted,
    DateTime? createdAt,
    DateTime? weekendDate,
  }) {
    return WeekendTask(
      id: id ?? this.id,
      title: title ?? this.title,
      memo: memo ?? this.memo,
      isCompleted: isCompleted ?? this.isCompleted,
      createdAt: createdAt ?? this.createdAt,
      weekendDate: weekendDate ?? this.weekendDate,
    );
  }

  /// 完了状態をトグル
  void toggleCompleted() {
    isCompleted = !isCompleted;
  }

  @override
  String toString() {
    return 'WeekendTask(id: $id, title: $title, isCompleted: $isCompleted)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is WeekendTask && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}
