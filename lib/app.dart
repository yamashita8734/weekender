import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/theme/app_theme.dart';
import 'core/constants/app_colors.dart';
import 'core/constants/app_constants.dart';
import 'core/constants/app_text_styles.dart';
import 'features/home/home_screen.dart';
import 'features/home/home_provider.dart';
import 'features/stock/stock_screen.dart';
import 'features/stock/stock_provider.dart';
import 'features/history/history_screen.dart';
import 'features/settings/settings_screen.dart';
import 'features/task/task_edit_screen.dart';
import 'shared/widgets/bottom_nav.dart';
import 'shared/widgets/app_text_field.dart';

/// 現在のタブを管理するプロバイダー
final currentTabProvider = StateProvider<NavTab>((ref) => NavTab.home);

/// メインアプリケーションウィジェット
class WeekenderApp extends StatelessWidget {
  const WeekenderApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppConstants.appName,
      theme: AppTheme.light,
      debugShowCheckedModeBanner: false,
      home: const MainScreen(),
    );
  }
}

/// メイン画面（タブナビゲーション付き）
class MainScreen extends ConsumerWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentTab = ref.watch(currentTabProvider);

    return Scaffold(
      body: IndexedStack(
        index: currentTab.index,
        children: const [
          HomeScreen(),
          StockScreen(),
          HistoryScreen(),
          SettingsScreen(),
        ],
      ),
      bottomNavigationBar: AppBottomNav(
        currentTab: currentTab,
        onTabChanged: (tab) {
          ref.read(currentTabProvider.notifier).state = tab;
        },
      ),
      floatingActionButton: _buildFAB(context, ref, currentTab),
    );
  }

  /// FABを構築
  Widget? _buildFAB(BuildContext context, WidgetRef ref, NavTab currentTab) {
    // ストック画面では常にFABを表示
    if (currentTab == NavTab.stock) {
      return FloatingActionButton(
        heroTag: 'stock_fab',
        onPressed: () {
          _showAddStockDialog(context, ref);
        },
        child: const Icon(Icons.add, size: 26),
      );
    }

    // ホーム画面ではタスクが1件以上ある場合のみFABを表示
    if (currentTab == NavTab.home) {
      final homeState = ref.watch(homeProvider);
      if (homeState.hasTasks) {
        return FloatingActionButton(
          heroTag: 'home_fab',
          onPressed: () {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => const TaskEditScreen(),
              ),
            );
          },
          child: const Icon(Icons.add, size: 26),
        );
      }
    }

    return null;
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
      ref.read(stockProvider.notifier).addStock(result);
    }
  }
}
