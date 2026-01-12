import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../data/models/weekend_task.dart';

/// タスクカード
class TaskCard extends StatelessWidget {
  final WeekendTask task;
  final VoidCallback? onTap;
  final VoidCallback? onToggle;
  final bool showMemo;

  const TaskCard({
    super.key,
    required this.task,
    this.onTap,
    this.onToggle,
    this.showMemo = true,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppConstants.cardRadius),
        border: Border.all(
          color: task.isCompleted ? AppColors.success : AppColors.accent,
          width: task.isCompleted ? 2 : 1,
        ),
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
                // チェックボックス
                GestureDetector(
                  onTap: onToggle,
                  behavior: HitTestBehavior.opaque,
                  child: Padding(
                    padding: const EdgeInsets.all(4),
                    child: _buildCheckbox(),
                  ),
                ),
                const SizedBox(width: 12),

                // タイトルとメモ
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        task.title,
                        style: task.isCompleted
                            ? AppTextStyles.taskTitleCompleted
                            : AppTextStyles.taskTitle,
                      ),
                      if (showMemo && task.memo != null && task.memo!.isNotEmpty) ...[
                        const SizedBox(height: 4),
                        Text(
                          task.memo!,
                          style: AppTextStyles.taskMemo,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ],
                  ),
                ),

                // 矢印アイコン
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

  Widget _buildCheckbox() {
    final isDisabled = onToggle == null;
    
    return Container(
      width: AppConstants.checkboxSize,
      height: AppConstants.checkboxSize,
      decoration: BoxDecoration(
        color: task.isCompleted 
            ? (isDisabled ? AppColors.disabled : AppColors.success)
            : Colors.transparent,
        borderRadius: BorderRadius.circular(AppConstants.checkboxRadius),
        border: task.isCompleted
            ? null
            : Border.all(
                color: isDisabled ? AppColors.disabled : AppColors.secondary,
                width: 2,
              ),
      ),
      child: task.isCompleted
          ? Icon(
              Icons.check,
              size: 14,
              color: isDisabled ? AppColors.textSecondary : Colors.white,
            )
          : null,
    );
  }
}
