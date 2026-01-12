import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../../core/constants/app_text_styles.dart';
import '../../data/models/mood.dart';
import '../../shared/widgets/app_button.dart';
import '../../shared/widgets/app_text_field.dart';
import '../home/home_provider.dart';
import 'review_provider.dart';

/// 振り返りモーダル
class ReviewModal extends ConsumerStatefulWidget {
  const ReviewModal({super.key});

  @override
  ConsumerState<ReviewModal> createState() => _ReviewModalState();
}

class _ReviewModalState extends ConsumerState<ReviewModal> {
  late TextEditingController _commentController;

  @override
  void initState() {
    super.initState();
    _commentController = TextEditingController();
  }

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(reviewProvider);

    return Container(
      height: MediaQuery.of(context).size.height * 0.9,
      decoration: const BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppConstants.sectionRadius),
        ),
      ),
      child: Column(
        children: [
          // ハンドル
          Container(
            margin: const EdgeInsets.only(top: 12),
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: AppColors.secondary,
              borderRadius: BorderRadius.circular(2),
            ),
          ),

          // ヘッダー
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const SizedBox(width: 32),
                Text(
                  '週末の振り返り',
                  style: AppTextStyles.heading,
                ),
                IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
          ),

          // コンテンツ
          Expanded(
            child: state.isLoading
                ? const Center(child: CircularProgressIndicator())
                : SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppConstants.screenPaddingH,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // 達成サマリー
                        _buildAchievementSummary(state),
                        const SizedBox(height: 24),

                        // タスク一覧
                        _buildTaskList(state),
                        const SizedBox(height: 24),

                        const Divider(),
                        const SizedBox(height: 16),

                        // 気分選択
                        _buildMoodSelector(state),
                        const SizedBox(height: 20),

                        // コメント入力
                        AppTextArea(
                          controller: _commentController,
                          labelText: '一言メモ（任意）',
                          hintText: '今週末の感想など',
                          maxLines: 2,
                          onChanged: (value) {
                            ref.read(reviewProvider.notifier).updateComment(value);
                          },
                        ),
                        const SizedBox(height: 24),

                        // 持ち越し選択
                        if (state.incompleteTasks.isNotEmpty) ...[
                          const Divider(),
                          const SizedBox(height: 16),
                          _buildCarryOverSection(state),
                          const SizedBox(height: 24),
                        ],

                        // 完了ボタン
                        SizedBox(
                          width: double.infinity,
                          child: AppPrimaryButton(
                            text: '完了',
                            isLoading: state.isSaving,
                            onPressed: state.canSave ? _onComplete : null,
                          ),
                        ),
                        const SizedBox(height: 32),
                      ],
                    ),
                  ),
          ),
        ],
      ),
    );
  }

  /// 達成サマリー
  Widget _buildAchievementSummary(ReviewState state) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppConstants.sectionPadding),
      decoration: BoxDecoration(
        color: AppColors.accent,
        borderRadius: BorderRadius.circular(AppConstants.sectionRadius),
      ),
      child: Column(
        children: [
          Text(
            '🎉 今週末おつかれさま！',
            style: AppTextStyles.sectionTitle,
          ),
          const SizedBox(height: 16),
          Text(
            '${state.completedCount} / ${state.totalCount} 達成',
            style: AppTextStyles.heading.copyWith(
              color: AppColors.primary,
              fontSize: 24,
            ),
          ),
          const SizedBox(height: 12),
          // プログレスバー
          Container(
            height: 12,
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(10),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: FractionallySizedBox(
                widthFactor: state.achievementRate,
                alignment: Alignment.centerLeft,
                child: Container(
                  decoration: const BoxDecoration(
                    gradient: AppColors.primaryGradient,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '${state.achievementPercentage}%',
            style: AppTextStyles.caption.copyWith(
              fontWeight: FontWeight.w600,
              color: AppColors.primary,
            ),
          ),
        ],
      ),
    );
  }

  /// タスク一覧
  Widget _buildTaskList(ReviewState state) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 完了タスク
        if (state.completedTasks.isNotEmpty) ...[
          ...state.completedTasks.map((task) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  children: [
                    Icon(
                      Icons.check_circle,
                      color: AppColors.success,
                      size: 20,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      task.title,
                      style: AppTextStyles.body,
                    ),
                  ],
                ),
              )),
        ],
        // 未完了タスク
        if (state.incompleteTasks.isNotEmpty) ...[
          ...state.incompleteTasks.map((task) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  children: [
                    Icon(
                      Icons.cancel,
                      color: AppColors.textSecondary,
                      size: 20,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      task.title,
                      style: AppTextStyles.bodySecondary,
                    ),
                  ],
                ),
              )),
        ],
      ],
    );
  }

  /// 気分選択
  Widget _buildMoodSelector(ReviewState state) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '今週末どうだった？',
          style: AppTextStyles.sectionTitle,
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: Mood.values.map((mood) {
            final isSelected = state.selectedMood == mood;
            return GestureDetector(
              onTap: () {
                ref.read(reviewProvider.notifier).selectMood(mood);
              },
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.accent : AppColors.surface,
                  borderRadius: BorderRadius.circular(AppConstants.cardRadius),
                  border: Border.all(
                    color: isSelected ? AppColors.primary : AppColors.secondary,
                    width: isSelected ? 2 : 1,
                  ),
                ),
                child: Column(
                  children: [
                    Text(
                      mood.emoji,
                      style: const TextStyle(fontSize: 28),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      mood.label,
                      style: AppTextStyles.caption.copyWith(
                        color: isSelected
                            ? AppColors.primary
                            : AppColors.textSecondary,
                        fontWeight:
                            isSelected ? FontWeight.w600 : FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  /// 持ち越しセクション
  Widget _buildCarryOverSection(ReviewState state) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '未達成を来週に持ち越す？',
          style: AppTextStyles.sectionTitle,
        ),
        const SizedBox(height: 12),
        ...state.incompleteTasks.map((task) {
          final isSelected = state.carryOverTaskIds.contains(task.id);
          return Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: GestureDetector(
              onTap: () {
                ref.read(reviewProvider.notifier).toggleCarryOver(task.id);
              },
              child: Row(
                children: [
                  Container(
                    width: 22,
                    height: 22,
                    decoration: BoxDecoration(
                      color: isSelected ? AppColors.primary : Colors.transparent,
                      borderRadius: BorderRadius.circular(6),
                      border: isSelected
                          ? null
                          : Border.all(color: AppColors.secondary, width: 2),
                    ),
                    child: isSelected
                        ? const Icon(
                            Icons.check,
                            size: 14,
                            color: Colors.white,
                          )
                        : null,
                  ),
                  const SizedBox(width: 12),
                  Text(
                    task.title,
                    style: AppTextStyles.body,
                  ),
                ],
              ),
            ),
          );
        }),
      ],
    );
  }

  Future<void> _onComplete() async {
    final success = await ref.read(reviewProvider.notifier).complete();

    if (success && mounted) {
      // ホーム画面を更新
      ref.read(homeProvider.notifier).refresh();
      Navigator.pop(context);

      // 完了メッセージを表示
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('振り返りを保存しました'),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }
}
