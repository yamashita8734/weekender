import 'package:flutter/material.dart';

/// アプリケーションのカラーパレット
/// テーマ: サンセットリラックス 🌅
class AppColors {
  AppColors._();

  // ===== Primary Colors =====
  /// メインアクション、強調、アクティブ状態
  static const Color primary = Color(0xFFFF7043);
  
  /// ボーダー、未選択状態
  static const Color secondary = Color(0xFFFFAB91);
  
  // ===== Background Colors =====
  /// 画面背景
  static const Color background = Color(0xFFFFF8F5);
  
  /// カード、モーダル背景
  static const Color surface = Color(0xFFFFFFFF);
  
  /// セクション背景、ハイライト
  static const Color accent = Color(0xFFFFE0B2);
  
  // ===== Text Colors =====
  /// 見出し、本文
  static const Color textPrimary = Color(0xFF3E2723);
  
  /// 補足テキスト、プレースホルダー
  static const Color textSecondary = Color(0xFF8D6E63);
  
  // ===== Semantic Colors =====
  /// 完了状態、チェックマーク
  static const Color success = Color(0xFF81C784);
  
  /// エラー状態
  static const Color error = Color(0xFFE57373);
  
  /// 警告状態
  static const Color warning = Color(0xFFFFB74D);
  
  // ===== Gradient =====
  /// ボタン、プログレスバー用グラデーション
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFFFF7043),
      Color(0xFFFFAB91),
    ],
  );
  
  // ===== Other =====
  /// ディバイダー、ボーダー
  static const Color divider = Color(0xFFFFE0B2);
  
  /// 無効状態
  static const Color disabled = Color(0xFFBDBDBD);
  
  /// オーバーレイ背景（モーダル用）
  static const Color overlay = Color(0x80000000);
  
  // ===== Mood Colors =====
  /// 😊 充実
  static const Color moodGood = Color(0xFF81C784);
  
  /// 😐 まあまあ
  static const Color moodNeutral = Color(0xFFFFB74D);
  
  /// 😢 イマイチ
  static const Color moodBad = Color(0xFF90A4AE);
}
