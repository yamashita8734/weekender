import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/utils/date_utils.dart' as app_date;
import '../../../data/models/weekend_summary.dart';
import '../../../data/models/mood.dart';

/// 履歴カード
class HistoryCard extends StatelessWidget {
  final WeekendSummary summary;
  final VoidCallback? onTap;

  const HistoryCard({
    super.key,
    required this.summary,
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
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                // 左側：日付
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      app_date.DateUtils.formatWeekendDateRangeShort(
                        summary.weekendDate,
                      ),
                      style: AppTextStyles.sectionTitle,
                    ),
                  ],
                ),
                const SizedBox(width: 16),

                // 中央：気分と達成率
                Expanded(
                  child: Row(
                    children: [
                      Text(
                        summary.mood.emoji,
                        style: const TextStyle(fontSize: 24),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        summary.mood.label,
                        style: AppTextStyles.body,
                      ),
                    ],
                  ),
                ),

                // 右側：達成率
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      '${summary.completedTasks}/${summary.totalTasks}達成',
                      style: AppTextStyles.caption,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${summary.achievementPercentage}%',
                      style: AppTextStyles.achievementCount,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
