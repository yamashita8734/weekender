import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../../core/constants/app_text_styles.dart';

/// ボトムナビゲーションのタブ
enum NavTab {
  home,
  stock,
  history,
  settings,
}

/// NavTab拡張
extension NavTabExtension on NavTab {
  /// アイコンを取得
  IconData get icon {
    switch (this) {
      case NavTab.home:
        return Icons.home_rounded;
      case NavTab.stock:
        return Icons.inventory_2_rounded;
      case NavTab.history:
        return Icons.bar_chart_rounded;
      case NavTab.settings:
        return Icons.settings_rounded;
    }
  }

  /// ラベルを取得
  String get label {
    switch (this) {
      case NavTab.home:
        return 'ホーム';
      case NavTab.stock:
        return 'ストック';
      case NavTab.history:
        return '履歴';
      case NavTab.settings:
        return '設定';
    }
  }

  /// インデックスを取得
  int get index {
    switch (this) {
      case NavTab.home:
        return 0;
      case NavTab.stock:
        return 1;
      case NavTab.history:
        return 2;
      case NavTab.settings:
        return 3;
    }
  }

  /// インデックスからNavTabを取得
  static NavTab fromIndex(int index) {
    switch (index) {
      case 0:
        return NavTab.home;
      case 1:
        return NavTab.stock;
      case 2:
        return NavTab.history;
      case 3:
        return NavTab.settings;
      default:
        return NavTab.home;
    }
  }
}

/// カスタムボトムナビゲーション
class AppBottomNav extends StatelessWidget {
  final NavTab currentTab;
  final ValueChanged<NavTab> onTabChanged;

  const AppBottomNav({
    super.key,
    required this.currentTab,
    required this.onTabChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: Border(
          top: BorderSide(color: AppColors.accent, width: 1),
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: NavTab.values.map((tab) {
              return _NavItem(
                tab: tab,
                isSelected: currentTab == tab,
                onTap: () => onTabChanged(tab),
              );
            }).toList(),
          ),
        ),
      ),
    );
  }
}

/// ナビゲーションアイテム
class _NavItem extends StatelessWidget {
  final NavTab tab;
  final bool isSelected;
  final VoidCallback onTap;

  const _NavItem({
    required this.tab,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 4,
        ),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.accent : Colors.transparent,
          borderRadius: BorderRadius.circular(AppConstants.navItemRadius),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              tab.icon,
              size: 22,
              color: isSelected ? AppColors.primary : AppColors.textSecondary,
            ),
            const SizedBox(height: 4),
            Text(
              tab.label,
              style: isSelected
                  ? AppTextStyles.navLabelActive
                  : AppTextStyles.navLabel,
            ),
          ],
        ),
      ),
    );
  }
}
