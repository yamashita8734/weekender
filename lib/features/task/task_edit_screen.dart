import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../../core/constants/app_text_styles.dart';
import '../../shared/widgets/app_button.dart';
import '../../shared/widgets/app_text_field.dart';
import '../../shared/widgets/confirm_dialog.dart';
import '../home/home_provider.dart';
import 'task_provider.dart';

/// タスク追加/編集画面
class TaskEditScreen extends ConsumerStatefulWidget {
  final String? taskId;

  const TaskEditScreen({
    super.key,
    this.taskId,
  });

  @override
  ConsumerState<TaskEditScreen> createState() => _TaskEditScreenState();
}

class _TaskEditScreenState extends ConsumerState<TaskEditScreen> {
  late TextEditingController _titleController;
  late TextEditingController _memoController;
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController();
    _memoController = TextEditingController();
  }

  @override
  void dispose() {
    _titleController.dispose();
    _memoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(taskEditProvider(widget.taskId));
    final isEditing = widget.taskId != null;

    // タスクデータをコントローラーに反映
    if (state.task != null && _titleController.text.isEmpty) {
      _titleController.text = state.task!.title;
      _memoController.text = state.task!.memo ?? '';
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          isEditing ? 'タスク編集' : 'タスク追加',
          style: AppTextStyles.appTitle,
        ),
      ),
      body: state.isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(AppConstants.screenPaddingH),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // タイトル入力
                    AppTextField(
                      controller: _titleController,
                      labelText: 'やること',
                      hintText: '週末にやりたいことを入力',
                      autofocus: !isEditing,
                      textInputAction: TextInputAction.next,
                      onChanged: (_) => setState(() {}),
                    ),
                    const SizedBox(height: 20),

                    // メモ入力
                    AppTextArea(
                      controller: _memoController,
                      labelText: 'メモ（任意）',
                      hintText: '補足があれば入力',
                      maxLines: 3,
                    ),
                    const SizedBox(height: 24),

                    // ストックセクション
                    if (state.stocks.isNotEmpty) ...[
                      const Divider(),
                      const SizedBox(height: 16),
                      Text(
                        '💡 ストックから選ぶ',
                        style: AppTextStyles.caption,
                      ),
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: AppConstants.chipSpacing,
                        runSpacing: AppConstants.chipSpacing,
                        children: state.stocks.map((stock) {
                          return GestureDetector(
                            onTap: () {
                              _titleController.text = stock.title;
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 8,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.surface,
                                borderRadius: BorderRadius.circular(AppConstants.chipRadius),
                                border: Border.all(color: AppColors.secondary),
                              ),
                              child: Text(
                                stock.title,
                                style: AppTextStyles.caption.copyWith(
                                  color: AppColors.textPrimary,
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 24),
                    ],

                    // 保存ボタン
                    SizedBox(
                      width: double.infinity,
                      child: AppPrimaryButton(
                        text: '保存',
                        isLoading: state.isSaving,
                        onPressed: _canSave ? _onSave : null,
                      ),
                    ),

                    // 削除ボタン（編集時のみ）
                    if (isEditing) ...[
                      const SizedBox(height: 16),
                      Center(
                        child: AppDeleteButton(
                          onPressed: _onDelete,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
    );
  }

  bool get _canSave => _titleController.text.trim().isNotEmpty;

  Future<void> _onSave() async {
    if (!_canSave) return;

    final notifier = ref.read(taskEditProvider(widget.taskId).notifier);
    final success = await notifier.saveTask(
      title: _titleController.text.trim(),
      memo: _memoController.text.trim().isNotEmpty
          ? _memoController.text.trim()
          : null,
    );

    if (success && mounted) {
      // ホーム画面を更新
      ref.read(homeProvider.notifier).refresh();
      Navigator.pop(context);
    }
  }

  Future<void> _onDelete() async {
    final confirm = await showDeleteConfirmDialog(
      context: context,
      title: 'タスクの削除',
      message: 'このタスクを削除しますか？',
    );

    if (confirm) {
      final notifier = ref.read(taskEditProvider(widget.taskId).notifier);
      final success = await notifier.deleteTask();

      if (success && mounted) {
        // ホーム画面を更新
        ref.read(homeProvider.notifier).refresh();
        Navigator.pop(context);
      }
    }
  }
}
