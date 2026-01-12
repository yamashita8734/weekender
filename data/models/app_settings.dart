import 'package:hive/hive.dart';
import '../../core/constants/app_constants.dart';

part 'app_settings.g.dart';

/// アプリ設定
@HiveType(typeId: 4)
class AppSettings extends HiveObject {
  /// 金曜通知の有効/無効
  @HiveField(0)
  bool fridayNotificationEnabled;

  /// 金曜通知の時（0-23）
  @HiveField(1)
  int fridayNotificationHour;

  /// 金曜通知の分（0-59）
  @HiveField(2)
  int fridayNotificationMinute;

  /// 日曜通知の有効/無効
  @HiveField(3)
  bool sundayNotificationEnabled;

  /// 日曜通知の時（0-23）
  @HiveField(4)
  int sundayNotificationHour;

  /// 日曜通知の分（0-59）
  @HiveField(5)
  int sundayNotificationMinute;

  AppSettings({
    this.fridayNotificationEnabled = true,
    this.fridayNotificationHour = AppConstants.fridayNotificationDefaultHour,
    this.fridayNotificationMinute = AppConstants.fridayNotificationDefaultMinute,
    this.sundayNotificationEnabled = true,
    this.sundayNotificationHour = AppConstants.sundayNotificationDefaultHour,
    this.sundayNotificationMinute = AppConstants.sundayNotificationDefaultMinute,
  });

  /// デフォルト設定を作成
  factory AppSettings.defaults() {
    return AppSettings();
  }

  /// 金曜通知時刻の表示文字列
  String get fridayNotificationTimeString =>
      '${fridayNotificationHour.toString().padLeft(2, '0')}:'
      '${fridayNotificationMinute.toString().padLeft(2, '0')}';

  /// 日曜通知時刻の表示文字列
  String get sundayNotificationTimeString =>
      '${sundayNotificationHour.toString().padLeft(2, '0')}:'
      '${sundayNotificationMinute.toString().padLeft(2, '0')}';

  /// コピーして新しいインスタンスを作成
  AppSettings copyWith({
    bool? fridayNotificationEnabled,
    int? fridayNotificationHour,
    int? fridayNotificationMinute,
    bool? sundayNotificationEnabled,
    int? sundayNotificationHour,
    int? sundayNotificationMinute,
  }) {
    return AppSettings(
      fridayNotificationEnabled:
          fridayNotificationEnabled ?? this.fridayNotificationEnabled,
      fridayNotificationHour:
          fridayNotificationHour ?? this.fridayNotificationHour,
      fridayNotificationMinute:
          fridayNotificationMinute ?? this.fridayNotificationMinute,
      sundayNotificationEnabled:
          sundayNotificationEnabled ?? this.sundayNotificationEnabled,
      sundayNotificationHour:
          sundayNotificationHour ?? this.sundayNotificationHour,
      sundayNotificationMinute:
          sundayNotificationMinute ?? this.sundayNotificationMinute,
    );
  }

  @override
  String toString() {
    return 'AppSettings('
        'fridayNotification: $fridayNotificationEnabled at $fridayNotificationTimeString, '
        'sundayNotification: $sundayNotificationEnabled at $sundayNotificationTimeString)';
  }
}
