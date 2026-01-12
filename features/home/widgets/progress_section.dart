import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/constants/app_text_styles.dart';

/// プログレスセクション（休日用）
class ProgressSection extends StatelessWidget {
  final int completedCount;
  final int totalCount;
  final VoidCallback? onReviewPressed;

  const ProgressSection({
    super.key,
    required this.completedCount,
    required this.totalCount,
    this.onReviewPressed,
  });

  double get _progress => totalCount > 0 ? completedCount / totalCount : 0;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppConstants.sectionPadding),
      decoration: BoxDecoration(
        color: AppColors.accent,
        borderRadius: BorderRadius.circular(AppConstants.sectionRadius),
      ),
      child: Column(
        children: [
          // タイトルと達成数
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '今週末の達成状況',
                style: AppTextStyles.sectionTitle,
              ),
              Text(
                '$completedCount/$totalCount 達成',
                style: AppTextStyles.achievementCount,
              ),
            ],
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
              child: Stack(
                children: [
                  AnimatedFractionallySizedBox(
                    duration: AppConstants.animationDuration,
                    widthFactor: _progress,
                    child: Container(
                      decoration: const BoxDecoration(
                        gradient: AppColors.primaryGradient,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // 振り返るボタン
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: onReviewPressed,
              style: OutlinedButton.styleFrom(
                backgroundColor: AppColors.surface,
                side: const BorderSide(color: AppColors.secondary),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppConstants.buttonRadiusSmall),
                ),
                padding: const EdgeInsets.symmetric(vertical: 10),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    '振り返る',
                    style: AppTextStyles.textButton,
                  ),
                  const SizedBox(width: 4),
                  Icon(
                    Icons.chevron_right,
                    color: AppColors.primary,
                    size: 20,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// アニメーション付きのFractionallySizedBox
class AnimatedFractionallySizedBox extends StatelessWidget {
  final Duration duration;
  final double widthFactor;
  final Widget child;

  const AnimatedFractionallySizedBox({
    super.key,
    required this.duration,
    required this.widthFactor,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: duration,
      curve: Curves.easeInOut,
      width: MediaQuery.of(context).size.width * widthFactor,
      child: child,
    );
  }
}
