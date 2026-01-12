import 'package:flutter/material.dart';
import 'app_colors.dart';

/// アプリケーションのテキストスタイル
class AppTextStyles {
  AppTextStyles._();

  // ===== Font Family =====
  static const String fontFamily = 'NotoSansJP';
  
  // ===== Headings =====
  /// アプリタイトル - 20px Bold
  static const TextStyle appTitle = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
    height: 1.4,
  );
  
  /// 見出し - 18px Bold
  static const TextStyle heading = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
    height: 1.4,
  );
  
  /// セクションタイトル - 15px SemiBold
  static const TextStyle sectionTitle = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
    height: 1.4,
  );
  
  // ===== Body =====
  /// 本文 - 15px Medium
  static const TextStyle body = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w500,
    color: AppColors.textPrimary,
    height: 1.5,
  );
  
  /// 本文（Secondary） - 15px Medium
  static const TextStyle bodySecondary = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w500,
    color: AppColors.textSecondary,
    height: 1.5,
  );
  
  // ===== Small =====
  /// 補足テキスト - 13px Regular
  static const TextStyle caption = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w400,
    color: AppColors.textSecondary,
    height: 1.4,
  );
  
  /// ラベル - 12px Regular
  static const TextStyle label = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: AppColors.textSecondary,
    height: 1.4,
  );
  
  // ===== Navigation =====
  /// ナビゲーションラベル - 10px Regular
  static const TextStyle navLabel = TextStyle(
    fontSize: 10,
    fontWeight: FontWeight.w400,
    color: AppColors.textSecondary,
    height: 1.2,
  );
  
  /// ナビゲーションラベル（アクティブ） - 10px SemiBold
  static const TextStyle navLabelActive = TextStyle(
    fontSize: 10,
    fontWeight: FontWeight.w600,
    color: AppColors.primary,
    height: 1.2,
  );
  
  // ===== Button =====
  /// ボタンテキスト - 14px SemiBold
  static const TextStyle button = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: Colors.white,
    height: 1.4,
  );
  
  /// テキストボタン - 14px SemiBold
  static const TextStyle textButton = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: AppColors.primary,
    height: 1.4,
  );
  
  // ===== Special =====
  /// カウントダウン数字 - 48px ExtraBold
  static const TextStyle countdownNumber = TextStyle(
    fontSize: 48,
    fontWeight: FontWeight.w800,
    color: AppColors.primary,
    height: 1.0,
  );
  
  /// 達成数 - 15px Bold
  static const TextStyle achievementCount = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w700,
    color: AppColors.primary,
    height: 1.4,
  );
  
  /// タスクタイトル - 15px Medium
  static const TextStyle taskTitle = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w500,
    color: AppColors.textPrimary,
    height: 1.4,
  );
  
  /// タスクタイトル（完了） - 15px Medium with strikethrough
  static const TextStyle taskTitleCompleted = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w500,
    color: AppColors.textSecondary,
    height: 1.4,
    decoration: TextDecoration.lineThrough,
  );
  
  /// タスクメモ - 12px Regular
  static const TextStyle taskMemo = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: AppColors.textSecondary,
    height: 1.4,
  );
}
