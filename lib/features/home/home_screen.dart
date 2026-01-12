import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../../core/constants/app_text_styles.dart';
import '../../shared/widgets/app_text_field.dart';
import '../task/task_edit_screen.dart';
import '../review/review_modal.dart';
import '../stock/stock_provider.dart';
import 'home_provider.dart';
import 'widgets/countdown_section.dart';
import 'widgets/progress_section.dart';
import 'widgets/task_card.dart';
import 'widgets/empty_task_prompt.dart';
import 'widgets/stock_chips.dart';

/// ホーム画面
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(homeProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        elevation: 0,
        title: Text(
          AppConstants.appName,
          style: AppTextStyles.appTitle,
        ),
      ),
      body: state.isLoading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: () => ref.read(homeProvider.notifier).refresh(),
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.all(AppConstants.screenPaddingH),
                child: state.isWeekend
                    ? _buildWeekendContent(context, ref, state)
                    : _buildWeekdayContent(context, ref, state),
              ),
            ),
    );
  }

  /// 平日のコンテンツ
  Widget _buildWeekdayContent(
    BuildContext context,
    WidgetRef ref,
    HomeState state,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // カウントダウンセクション
        CountdownSection(
          daysUntilWeekend: state.daysUntilWeekend,
          weekendDateRange: state.weekendDateRange,
        ),
        const SizedBox(height: AppConstants.sectionSpacing),

        // タスクリストまたは空の状態
        if (state.hasTasks) ...[
          Text(
            '今週末のやること（${state.totalCount}件）',
            style: AppTextStyles.caption.copyWith(
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 12),
          ...state.tasks.map((task) => Padding(
                padding: const EdgeInsets.only(bottom: AppConstants.cardSpacing),
                child: TaskCard(
                  task: task,
                  onTap: () => _navigateToTaskEdit(context, task.id),
                  onToggle: () {
                    ref.read(homeProvider.notifier).toggleTaskCompletion(task.id);
                  },
                  showMemo: false,
                ),
              )),
        ] else
          EmptyTaskPrompt(
            onAddPressed: () => _navigateToTaskAdd(context),
          ),

        const SizedBox(height: AppConstants.sectionSpacing),

        // ストックセクション
        StockChips(
          stocks: state.stocks,
          onStockTap: (stock) async {
            final confirm = await _showAddFromStockDialog(context, stock.title);
            if (confirm == true) {
              ref.read(homeProvider.notifier).addTaskFromStock(stock);
            }
          },
          onAddPressed: () => _showAddStockDialog(context, ref),
        ),
      ],
    );
  }

  /// 休日のコンテンツ
  Widget _buildWeekendContent(
    BuildContext context,
    WidgetRef ref,
    HomeState state,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ヘッダー
        Center(
          child: Column(
            children: [
              Text(
                '🎉 週末だ！',
                style: AppTextStyles.heading,
              ),
              const SizedBox(height: 2),
              Text(
                state.weekendDateRange,
                style: AppTextStyles.caption,
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),

        // タスクがある場合
        if (state.hasTasks) ...[
          // プログレスセクション
          ProgressSection(
            completedCount: state.completedCount,
            totalCount: state.totalCount,
            onReviewPressed: () => _showReviewModal(context),
          ),
          const SizedBox(height: AppConstants.sectionSpacing),

          // タスクリスト
          ...state.tasks.map((task) => Padding(
                padding: const EdgeInsets.only(bottom: AppConstants.cardSpacing),
                child: TaskCard(
                  task: task,
                  onTap: () => _navigateToTaskEdit(context, task.id),
                  onToggle: () {
                    ref.read(homeProvider.notifier).toggleTaskCompletion(task.id);
                  },
                  showMemo: true,
                ),
              )),
        ] else
          // 空の状態（休日）
          EmptyWeekendPrompt(
            onAddPressed: () => _navigateToTaskAdd(context),
          ),
      ],
    );
  }

  /// タスク追加画面へ遷移
  void _navigateToTaskAdd(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => const TaskEditScreen(),
      ),
    );
  }

  /// タスク編集画面へ遷移
  void _navigateToTaskEdit(BuildContext context, String taskId) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => TaskEditScreen(taskId: taskId),
      ),
    );
  }

  /// 振り返りモーダルを表示
  void _showReviewModal(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const ReviewModal(),
    );
  }

  /// ストックから追加確認ダイアログ
  Future<bool?> _showAddFromStockDialog(BuildContext context, String title) {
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

  /// ストック追加ダイアログを表示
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
      await ref.read(stockProvider.notifier).addStock(result);
      ref.read(homeProvider.notifier).refresh();
    }
  }
}
