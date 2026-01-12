import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../../core/constants/app_text_styles.dart';
import '../../core/utils/date_utils.dart' as app_date;
import '../../data/models/weekend_summary.dart';
import '../../data/models/mood.dart';

/// 履歴詳細画面
class HistoryDetailScreen extends StatelessWidget {
  final WeekendSummary summary;

  const HistoryDetailScreen({
    super.key,
    required this.summary,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          app_date.DateUtils.formatWeekendDateRangeShort(summary.weekendDate),
          style: AppTextStyles.appTitle,
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppConstants.screenPaddingH),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // サマリーセクション
            _buildSummarySection(),
            const SizedBox(height: 24),

            // タスク一覧
            _buildTasksSection(),

            // コメント
            if (summary.comment != null && summary.comment!.isNotEmpty) ...[
              const SizedBox(height: 24),
              _buildCommentSection(),
            ],
          ],
        ),
      ),
    );
  }

  /// サマリーセクション
  Widget _buildSummarySection() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppConstants.sectionPadding),
      decoration: BoxDecoration(
        color: AppColors.accent,
        borderRadius: BorderRadius.circular(AppConstants.sectionRadius),
      ),
      child: Column(
        children: [
          // 気分
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                summary.mood.emoji,
                style: const TextStyle(fontSize: 36),
              ),
              const SizedBox(width: 8),
              Text(
                summary.mood.label,
                style: AppTextStyles.heading,
              ),
            ],
          ),
          const SizedBox(height: 16),

          // 達成率
          Text(
            '${summary.completedTasks} / ${summary.totalTasks} 達成',
            style: AppTextStyles.sectionTitle.copyWith(
              color: AppColors.primary,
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
                widthFactor: summary.achievementRate,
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
            '${summary.achievementPercentage}%',
            style: AppTextStyles.caption.copyWith(
              fontWeight: FontWeight.w600,
              color: AppColors.primary,
            ),
          ),
        ],
      ),
    );
  }

  /// タスク一覧セクション
  Widget _buildTasksSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'やったこと',
          style: AppTextStyles.sectionTitle,
        ),
        const SizedBox(height: 12),

        // 完了タスク
        ...summary.completedTaskTitles.map((title) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                children: [
                  Icon(
                    Icons.check_circle,
                    color: AppColors.success,
                    size: 20,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      title,
                      style: AppTextStyles.body,
                    ),
                  ),
                ],
              ),
            )),

        // 未完了タスク
        ...summary.incompletedTaskTitles.map((title) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                children: [
                  Icon(
                    Icons.cancel,
                    color: AppColors.textSecondary,
                    size: 20,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      title,
                      style: AppTextStyles.bodySecondary,
                    ),
                  ),
                ],
              ),
            )),
      ],
    );
  }

  /// コメントセクション
  Widget _buildCommentSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'メモ',
          style: AppTextStyles.sectionTitle,
        ),
        const SizedBox(height: 8),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(AppConstants.cardRadius),
            border: Border.all(color: AppColors.accent),
          ),
          child: Text(
            summary.comment!,
            style: AppTextStyles.body,
          ),
        ),
      ],
    );
  }
}
