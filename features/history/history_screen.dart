import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../../core/constants/app_text_styles.dart';
import 'history_provider.dart';
import 'history_detail_screen.dart';
import 'widgets/history_card.dart';

/// 履歴画面
class HistoryScreen extends ConsumerWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(historyProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        elevation: 0,
        title: Text(
          '履歴',
          style: AppTextStyles.appTitle,
        ),
      ),
      body: state.isLoading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: () => ref.read(historyProvider.notifier).refresh(),
              child: state.hasSummaries
                  ? _buildHistoryList(context, state)
                  : _buildEmptyState(),
            ),
    );
  }

  Widget _buildHistoryList(BuildContext context, HistoryState state) {
    return ListView(
      padding: const EdgeInsets.all(AppConstants.screenPaddingH),
      children: [
        Text(
          '📊 週末の達成履歴',
          style: AppTextStyles.caption,
        ),
        const SizedBox(height: 16),
        ...state.summaries.map((summary) => Padding(
              padding: const EdgeInsets.only(bottom: AppConstants.cardSpacing),
              child: HistoryCard(
                summary: summary,
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => HistoryDetailScreen(summary: summary),
                    ),
                  );
                },
              ),
            )),
      ],
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppConstants.screenPaddingH),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(32),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(AppConstants.sectionRadius),
                border: Border.all(color: AppColors.secondary, width: 2),
              ),
              child: Column(
                children: [
                  Text(
                    'まだ履歴がありません',
                    style: AppTextStyles.sectionTitle,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '週末の振り返りを\n完了すると\nここに記録されます',
                    style: AppTextStyles.caption,
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
