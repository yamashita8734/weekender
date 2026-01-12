/// アプリケーション定数
class AppConstants {
  AppConstants._();

  // ===== App Info =====
  static const String appName = 'Weekender';
  static const String appSubtitle = '週末やることリスト';
  static const String appVersion = '1.0.0';
  
  // ===== Contact =====
  static const String contactEmail = 'appstake35@gmail.com';
  static const String privacyPolicyUrl = ''; // TODO: 設定
  
  // ===== UI Dimensions =====
  /// カード角丸
  static const double cardRadius = 12.0;
  
  /// セクション角丸
  static const double sectionRadius = 16.0;
  
  /// ボタン角丸（通常）
  static const double buttonRadius = 24.0;
  
  /// ボタン角丸（カード内）
  static const double buttonRadiusSmall = 10.0;
  
  /// チップ角丸
  static const double chipRadius = 20.0;
  
  /// チェックボックス角丸
  static const double checkboxRadius = 6.0;
  
  /// ナビゲーションアイテム角丸
  static const double navItemRadius = 12.0;
  
  // ===== UI Sizes =====
  /// チェックボックスサイズ
  static const double checkboxSize = 22.0;
  
  /// FABサイズ
  static const double fabSize = 56.0;
  
  /// FAB角丸
  static const double fabRadius = 16.0;
  
  /// 最小タップ領域
  static const double minTapSize = 44.0;
  
  // ===== Padding =====
  /// 画面パディング（水平）
  static const double screenPaddingH = 20.0;
  
  /// 画面パディング（垂直）
  static const double screenPaddingV = 16.0;
  
  /// カード内パディング
  static const double cardPadding = 16.0;
  
  /// セクション内パディング
  static const double sectionPadding = 20.0;
  
  // ===== Spacing =====
  /// カード間スペース
  static const double cardSpacing = 10.0;
  
  /// セクション間スペース
  static const double sectionSpacing = 20.0;
  
  /// チップ間スペース
  static const double chipSpacing = 8.0;
  
  // ===== Animation =====
  /// 標準アニメーション時間
  static const Duration animationDuration = Duration(milliseconds: 200);
  
  /// 長めのアニメーション時間
  static const Duration animationDurationLong = Duration(milliseconds: 300);
  
  // ===== Notification =====
  /// 金曜通知デフォルト時刻（時）
  static const int fridayNotificationDefaultHour = 18;
  
  /// 金曜通知デフォルト時刻（分）
  static const int fridayNotificationDefaultMinute = 0;
  
  /// 日曜通知デフォルト時刻（時）
  static const int sundayNotificationDefaultHour = 20;
  
  /// 日曜通知デフォルト時刻（分）
  static const int sundayNotificationDefaultMinute = 0;
  
  /// 金曜通知タイトル
  static const String fridayNotificationTitle = 'Weekender';
  
  /// 金曜通知本文
  static const String fridayNotificationBody = '今週末は何する？🎉';
  
  /// 日曜通知タイトル
  static const String sundayNotificationTitle = 'Weekender';
  
  /// 日曜通知本文
  static const String sundayNotificationBody = '週末どうだった？振り返ろう✨';
  
  // ===== Task =====
  /// 推奨タスク数（最小）
  static const int recommendedTaskMin = 3;
  
  /// 推奨タスク数（最大）
  static const int recommendedTaskMax = 5;
  
  // ===== Hive Box Names =====
  static const String tasksBoxName = 'tasks';
  static const String stockBoxName = 'stock';
  static const String summaryBoxName = 'summary';
  static const String settingsBoxName = 'settings';
}
