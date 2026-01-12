import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../../core/constants/app_text_styles.dart';
import '../../shared/widgets/confirm_dialog.dart';
import '../home/home_provider.dart';
import '../stock/stock_provider.dart';
import '../history/history_provider.dart';
import 'settings_provider.dart';

/// 設定画面
class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(settingsProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        elevation: 0,
        title: Text(
          '設定',
          style: AppTextStyles.appTitle,
        ),
      ),
      body: state.isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(AppConstants.screenPaddingH),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 通知セクション
                  _buildSectionTitle('🔔 通知'),
                  const SizedBox(height: 12),
                  _buildNotificationCard(
                    context,
                    ref,
                    title: '金曜の通知',
                    enabled: state.settings.fridayNotificationEnabled,
                    time: state.settings.fridayNotificationTimeString,
                    onToggle: (value) {
                      ref
                          .read(settingsProvider.notifier)
                          .toggleFridayNotification(value);
                    },
                    onTimeTap: () => _showTimePicker(
                      context,
                      ref,
                      state.settings.fridayNotificationHour,
                      state.settings.fridayNotificationMinute,
                      isFriday: true,
                    ),
                  ),
                  const SizedBox(height: AppConstants.cardSpacing),
                  _buildNotificationCard(
                    context,
                    ref,
                    title: '日曜の通知',
                    enabled: state.settings.sundayNotificationEnabled,
                    time: state.settings.sundayNotificationTimeString,
                    onToggle: (value) {
                      ref
                          .read(settingsProvider.notifier)
                          .toggleSundayNotification(value);
                    },
                    onTimeTap: () => _showTimePicker(
                      context,
                      ref,
                      state.settings.sundayNotificationHour,
                      state.settings.sundayNotificationMinute,
                      isFriday: false,
                    ),
                  ),
                  const SizedBox(height: 24),

                  // アプリセクション
                  _buildSectionTitle('📱 アプリ'),
                  const SizedBox(height: 12),
                  _buildSettingItem(
                    title: 'データを削除',
                    trailing: const Icon(
                      Icons.chevron_right,
                      color: AppColors.textSecondary,
                    ),
                    onTap: () => _showDeleteDataDialog(context, ref),
                  ),
                  const SizedBox(height: 24),

                  // その他セクション
                  _buildSectionTitle('ℹ️ その他'),
                  const SizedBox(height: 12),
                  _buildSettingItem(
                    title: 'プライバシーポリシー',
                    trailing: const Icon(
                      Icons.chevron_right,
                      color: AppColors.textSecondary,
                    ),
                    onTap: () {
                      // TODO: プライバシーポリシー画面へ遷移
                    },
                  ),
                  const Divider(height: 1),
                  _buildSettingItem(
                    title: 'お問い合わせ',
                    trailing: const Icon(
                      Icons.chevron_right,
                      color: AppColors.textSecondary,
                    ),
                    onTap: () {
                      // TODO: メーラー起動
                    },
                  ),
                  const Divider(height: 1),
                  _buildSettingItem(
                    title: 'バージョン',
                    trailing: Text(
                      AppConstants.appVersion,
                      style: AppTextStyles.caption,
                    ),
                  ),
                ],
              ),
            ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: AppTextStyles.caption.copyWith(
        fontWeight: FontWeight.w500,
      ),
    );
  }

  Widget _buildNotificationCard(
    BuildContext context,
    WidgetRef ref, {
    required String title,
    required bool enabled,
    required String time,
    required ValueChanged<bool> onToggle,
    required VoidCallback onTimeTap,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppConstants.cardRadius),
        border: Border.all(color: AppColors.accent),
      ),
      child: Column(
        children: [
          // トグル行
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 12,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(title, style: AppTextStyles.body),
                Switch(
                  value: enabled,
                  onChanged: onToggle,
                  activeColor: AppColors.primary,
                ),
              ],
            ),
          ),
          // 時刻行
          if (enabled) ...[
            const Divider(height: 1),
            InkWell(
              onTap: onTimeTap,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 14,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('時刻', style: AppTextStyles.body),
                    Text(time, style: AppTextStyles.body),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildSettingItem({
    required String title,
    Widget? trailing,
    VoidCallback? onTap,
  }) {
    return Container(
      color: AppColors.surface,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 14,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title, style: AppTextStyles.body),
              if (trailing != null) trailing,
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _showTimePicker(
    BuildContext context,
    WidgetRef ref,
    int currentHour,
    int currentMinute, {
    required bool isFriday,
  }) async {
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: currentHour, minute: currentMinute),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            timePickerTheme: TimePickerThemeData(
              backgroundColor: AppColors.surface,
              hourMinuteColor: AppColors.accent,
              dialBackgroundColor: AppColors.accent,
            ),
          ),
          child: child!,
        );
      },
    );

    if (time != null) {
      if (isFriday) {
        ref
            .read(settingsProvider.notifier)
            .updateFridayNotificationTime(time.hour, time.minute);
      } else {
        ref
            .read(settingsProvider.notifier)
            .updateSundayNotificationTime(time.hour, time.minute);
      }
    }
  }

  Future<void> _showDeleteDataDialog(
    BuildContext context,
    WidgetRef ref,
  ) async {
    final confirm = await showConfirmDialog(
      context: context,
      title: 'データの削除',
      message: 'すべてのデータ（タスク、ストック、履歴）を削除しますか？\n\nこの操作は取り消せません。',
      confirmText: '削除',
      isDestructive: true,
    );

    if (confirm) {
      final success =
          await ref.read(settingsProvider.notifier).deleteAllData();

      if (success && context.mounted) {
        // 各画面のデータをリフレッシュ
        ref.read(homeProvider.notifier).refresh();
        ref.read(stockProvider.notifier).refresh();
        ref.read(historyProvider.notifier).refresh();

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('すべてのデータを削除しました'),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    }
  }
}
