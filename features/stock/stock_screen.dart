import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../../core/constants/app_text_styles.dart';
import '../../shared/widgets/app_button.dart';
import '../../shared/widgets/app_text_field.dart';
import '../../shared/widgets/confirm_dialog.dart';
import '../home/home_provider.dart';
import 'stock_provider.dart';

/// ストック画面
class StockScreen extends ConsumerWidget {
  const StockScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(stockProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        elevation: 0,
        title: Text(
          'ストック',
          style: AppTextStyles.appTitle,
        ),
      ),
      body: state.isLoading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: () => ref.read(stockProvider.notifier).refresh(),
              child: state.hasStocks
                  ? _buildStockList(context, ref, state)
                  : _buildEmptyState(context, ref),
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddStockDialog(context, ref),
        child: const Icon(Icons.add, size: 26),
      ),
    );
  }

  Widget _buildStockList(
    BuildContext context,
    WidgetRef ref,
    StockState state,
  ) {
    return ListView(
      padding: const EdgeInsets.all(AppConstants.screenPaddingH),
      children: [
        Text(
          '💡 いつかやりたいこと',
          style: AppTextStyles.caption,
        ),
        const SizedBox(height: 4),
        Text(
          'タップで今週末に追加',
          style: AppTextStyles.label,
        ),
        const SizedBox(height: 16),
        ...state.stocks.map((stock) => Padding(
              padding: const EdgeInsets.only(bottom: AppConstants.cardSpacing),
              child: Dismissible(
                key: Key(stock.id),
                direction: DismissDirection.endToStart,
                background: Container(
                  alignment: Alignment.centerRight,
                  padding: const EdgeInsets.only(right: 20),
                  decoration: BoxDecoration(
                    color: AppColors.error,
                    borderRadius: BorderRadius.circular(AppConstants.cardRadius),
                  ),
                  child: const Icon(
                    Icons.delete,
                    color: Colors.white,
                  ),
                ),
                confirmDismiss: (_) async {
                  return await showDeleteConfirmDialog(
                    context: context,
                    title: 'ストックの削除',
                    message: '「${stock.title}」を削除しますか？',
                  );
                },
                onDismissed: (_) {
                  ref.read(stockProvider.notifier).deleteStock(stock.id);
                },
                child: _StockItemCard(
                  title: stock.title,
                  onTap: () async {
                    final confirm = await _showAddToWeekendDialog(
                      context,
                      stock.title,
                    );
                    if (confirm == true) {
                      await ref
                          .read(stockProvider.notifier)
                          .addTaskFromStock(stock);
                      ref.read(homeProvider.notifier).refresh();
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('「${stock.title}」を今週末に追加しました'),
                            behavior: SnackBarBehavior.floating,
                          ),
                        );
                      }
                    }
                  },
                ),
              ),
            )),
      ],
    );
  }

  Widget _buildEmptyState(BuildContext context, WidgetRef ref) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppConstants.screenPaddingH),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(32),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(AppConstants.sectionRadius),
                border: Border.all(color: AppColors.secondary, width: 2),
              ),
              child: Column(
                children: [
                  Text(
                    'まだストックがありません',
                    style: AppTextStyles.sectionTitle,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '平日に思いついた\nやりたいことをメモ\nしておきましょう',
                    style: AppTextStyles.caption,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  AppPrimaryButton(
                    text: 'アイデアを追加',
                    icon: Icons.add,
                    onPressed: () => _showAddStockDialog(context, ref),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _showAddStockDialog(BuildContext context, WidgetRef ref) async {
    final controller = TextEditingController();

    final result = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppConstants.sectionRadius),
        ),
        title: Text('アイデアを追加', style: AppTextStyles.heading),
        content: AppTextField(
          controller: controller,
          hintText: 'いつかやりたいこと',
          autofocus: true,
          onSubmitted: (value) {
            if (value.trim().isNotEmpty) {
              Navigator.pop(context, value.trim());
            }
          },
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'キャンセル',
              style: AppTextStyles.textButton.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
          ),
          TextButton(
            onPressed: () {
              if (controller.text.trim().isNotEmpty) {
                Navigator.pop(context, controller.text.trim());
              }
            },
            child: Text('追加', style: AppTextStyles.textButton),
          ),
        ],
      ),
    );

    if (result != null) {
      ref.read(stockProvider.notifier).addStock(result);
    }
  }

  Future<bool?> _showAddToWeekendDialog(
    BuildContext context,
    String title,
  ) {
    return showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppConstants.sectionRadius),
        ),
        title: Text('今週末に追加', style: AppTextStyles.heading),
        content: Text(
          '「$title」を今週末のやることに追加しますか？',
          style: AppTextStyles.body,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(
              'キャンセル',
              style: AppTextStyles.textButton.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text('追加', style: AppTextStyles.textButton),
          ),
        ],
      ),
    );
  }
}

/// ストックアイテムカード
class _StockItemCard extends StatelessWidget {
  final String title;
  final VoidCallback? onTap;

  const _StockItemCard({
    required this.title,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppConstants.cardRadius),
        border: Border.all(color: AppColors.accent),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0D000000),
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppConstants.cardRadius),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 14,
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    title,
                    style: AppTextStyles.taskTitle,
                  ),
                ),
                Icon(
                  Icons.chevron_right,
                  color: AppColors.textSecondary,
                  size: 20,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
