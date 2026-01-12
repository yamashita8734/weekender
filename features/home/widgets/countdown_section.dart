import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/constants/app_text_styles.dart';

/// カウントダウンセクション（平日用）
class CountdownSection extends StatelessWidget {
  final int daysUntilWeekend;
  final String weekendDateRange;

  const CountdownSection({
    super.key,
    required this.daysUntilWeekend,
    required this.weekendDateRange,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: AppConstants.sectionPadding,
        vertical: 24,
      ),
      decoration: BoxDecoration(
        color: AppColors.accent,
        borderRadius: BorderRadius.circular(AppConstants.sectionRadius),
      ),
      child: Column(
        children: [
          // 次の週末まで
          Text(
            '🗓️ 次の週末まで',
            style: AppTextStyles.caption,
          ),
          const SizedBox(height: 8),

          // あと X 日
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                'あと',
                style: AppTextStyles.body.copyWith(
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(width: 4),
              Text(
                '$daysUntilWeekend',
                style: AppTextStyles.countdownNumber,
              ),
              const SizedBox(width: 4),
              Text(
                '日',
                style: AppTextStyles.body.copyWith(
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),

          // 日付範囲
          Text(
            weekendDateRange,
            style: AppTextStyles.caption,
          ),
        ],
      ),
    );
  }
}
