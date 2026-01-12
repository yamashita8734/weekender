import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/theme/app_theme.dart';
import 'core/constants/app_constants.dart';
import 'features/home/home_screen.dart';
import 'features/stock/stock_screen.dart';
import 'features/history/history_screen.dart';
import 'features/settings/settings_screen.dart';
import 'shared/widgets/bottom_nav.dart';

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
    // ホームとストック画面でのみFABを表示
    if (currentTab != NavTab.home && currentTab != NavTab.stock) {
      return null;
    }

    return FloatingActionButton(
      onPressed: () {
        _onFABPressed(context, ref, currentTab);
      },
      child: const Icon(Icons.add, size: 26),
    );
  }

  /// FABタップ時の処理
  void _onFABPressed(BuildContext context, WidgetRef ref, NavTab currentTab) {
    if (currentTab == NavTab.home) {
      // タスク追加画面へ遷移
      Navigator.of(context).pushNamed('/task/add');
    } else if (currentTab == NavTab.stock) {
      // ストック追加ダイアログを表示
      _showAddStockDialog(context, ref);
    }
  }

  /// ストック追加ダイアログを表示
  void _showAddStockDialog(BuildContext context, WidgetRef ref) {
    // TODO: ストック追加ダイアログを実装
  }
}
