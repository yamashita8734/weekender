import 'package:hive/hive.dart';

part 'stock_item.g.dart';

/// ストック（いつかやりたいこと）
@HiveType(typeId: 1)
class StockItem extends HiveObject {
  /// ユニークID
  @HiveField(0)
  final String id;

  /// タイトル
  @HiveField(1)
  String title;

  /// 作成日時
  @HiveField(2)
  final DateTime createdAt;

  StockItem({
    required this.id,
    required this.title,
    required this.createdAt,
  });

  /// コピーして新しいインスタンスを作成
  StockItem copyWith({
    String? id,
    String? title,
    DateTime? createdAt,
  }) {
    return StockItem(
      id: id ?? this.id,
      title: title ?? this.title,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  String toString() {
    return 'StockItem(id: $id, title: $title)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is StockItem && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}
