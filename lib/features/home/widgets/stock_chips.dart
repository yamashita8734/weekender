import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../data/models/stock_item.dart';

/// ストックチップセクション
class StockChips extends StatelessWidget {
  final List<StockItem> stocks;
  final Function(StockItem)? onStockTap;
  final VoidCallback? onAddPressed;

  const StockChips({
    super.key,
    required this.stocks,
    this.onStockTap,
    this.onAddPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              '💡 ストックから選ぶ',
              style: AppTextStyles.caption,
            ),
          ],
        ),
        const SizedBox(height: 10),
        if (stocks.isNotEmpty)
          Wrap(
            spacing: AppConstants.chipSpacing,
            runSpacing: AppConstants.chipSpacing,
            children: stocks.map((stock) {
              return _StockChip(
                title: stock.title,
                onTap: () => onStockTap?.call(stock),
              );
            }).toList(),
          )
        else
          _EmptyStockPrompt(onAddPressed: onAddPressed),
      ],
    );
  }
}

/// ストックチップ
class _StockChip extends StatelessWidget {
  final String title;
  final VoidCallback? onTap;

  const _StockChip({
    required this.title,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 8,
        ),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(AppConstants.chipRadius),
          border: Border.all(color: AppColors.secondary),
        ),
        child: Text(
          title,
          style: AppTextStyles.caption.copyWith(
            color: AppColors.textPrimary,
          ),
        ),
      ),
    );
  }
}

/// 空のストックプロンプト
class _EmptyStockPrompt extends StatelessWidget {
  final VoidCallback? onAddPressed;

  const _EmptyStockPrompt({this.onAddPressed});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppConstants.cardRadius),
        border: Border.all(
          color: AppColors.secondary,
          style: BorderStyle.solid,
        ),
      ),
      child: Column(
        children: [
          Text(
            'まだストックがありません',
            style: AppTextStyles.caption,
          ),
          const SizedBox(height: 8),
          GestureDetector(
            onTap: onAddPressed,
            child: Text(
              '+ アイデアを追加',
              style: AppTextStyles.caption.copyWith(
                color: AppColors.primary,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
