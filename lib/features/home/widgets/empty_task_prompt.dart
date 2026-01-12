import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../shared/widgets/app_button.dart';

/// 空のタスクプロンプト（平日用）
class EmptyTaskPrompt extends StatelessWidget {
  final VoidCallback? onAddPressed;

  const EmptyTaskPrompt({
    super.key,
    this.onAddPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: 24,
        vertical: 32,
      ),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppConstants.sectionRadius),
        border: Border.all(
          color: AppColors.secondary,
          width: 2,
        ),
      ),
      child: Column(
        children: [
          const Text(
            '📝',
            style: TextStyle(fontSize: 40),
          ),
          const SizedBox(height: 12),
          Text(
            '週末の予定を立てよう！',
            style: AppTextStyles.sectionTitle,
          ),
          const SizedBox(height: 8),
          Text(
            'やりたいことを3〜5個がおすすめ',
            style: AppTextStyles.caption,
          ),
          const SizedBox(height: 16),
          AppPrimaryButton(
            text: 'やることを追加',
            icon: Icons.add,
            onPressed: onAddPressed,
          ),
        ],
      ),
    );
  }
}

/// 空のタスクプロンプト（休日用）
class EmptyWeekendPrompt extends StatelessWidget {
  final VoidCallback? onAddPressed;

  const EmptyWeekendPrompt({
    super.key,
    this.onAddPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: 24,
        vertical: 32,
      ),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppConstants.sectionRadius),
        border: Border.all(
          color: AppColors.secondary,
          width: 2,
        ),
      ),
      child: Column(
        children: [
          Text(
            'まだ予定がありません',
            style: AppTextStyles.sectionTitle,
          ),
          const SizedBox(height: 8),
          Text(
            '今からでも追加できます',
            style: AppTextStyles.caption,
          ),
          const SizedBox(height: 16),
          AppPrimaryButton(
            text: 'やることを追加',
            icon: Icons.add,
            onPressed: onAddPressed,
          ),
        ],
      ),
    );
  }
}
