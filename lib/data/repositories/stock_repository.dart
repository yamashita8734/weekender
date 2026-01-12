import 'package:hive/hive.dart';
import 'package:uuid/uuid.dart';
import '../models/stock_item.dart';
import '../../core/constants/app_constants.dart';

/// ストックリポジトリ
class StockRepository {
  static const _uuid = Uuid();
  
  Box<StockItem>? _box;

  /// Boxを取得
  Future<Box<StockItem>> get box async {
    _box ??= await Hive.openBox<StockItem>(AppConstants.stockBoxName);
    return _box!;
  }

  /// 全ストックを取得（作成日順）
  Future<List<StockItem>> getAllStock() async {
    final stockBox = await box;
    
    return stockBox.values.toList()
      ..sort((a, b) => a.createdAt.compareTo(b.createdAt));
  }

  /// ストックを追加
  Future<StockItem> addStock(String title) async {
    final stockBox = await box;
    
    final item = StockItem(
      id: _uuid.v4(),
      title: title,
      createdAt: DateTime.now(),
    );
    
    await stockBox.put(item.id, item);
    return item;
  }

  /// ストックを更新
  Future<void> updateStock(StockItem item) async {
    final stockBox = await box;
    await stockBox.put(item.id, item);
  }

  /// ストックを削除
  Future<void> deleteStock(String itemId) async {
    final stockBox = await box;
    await stockBox.delete(itemId);
  }

  /// IDでストックを取得
  Future<StockItem?> getStockById(String itemId) async {
    final stockBox = await box;
    return stockBox.get(itemId);
  }

  /// ストック数を取得
  Future<int> getStockCount() async {
    final stockBox = await box;
    return stockBox.length;
  }

  /// すべてのストックを削除
  Future<void> deleteAllStock() async {
    final stockBox = await box;
    await stockBox.clear();
  }

  /// Boxを閉じる
  Future<void> close() async {
    await _box?.close();
    _box = null;
  }
}
