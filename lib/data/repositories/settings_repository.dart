import 'package:hive/hive.dart';
import '../models/app_settings.dart';
import '../../core/constants/app_constants.dart';

/// 設定リポジトリ
class SettingsRepository {
  static const String _settingsKey = 'app_settings';
  
  Box<AppSettings>? _box;

  /// Boxを取得
  Future<Box<AppSettings>> get box async {
    _box ??= await Hive.openBox<AppSettings>(AppConstants.settingsBoxName);
    return _box!;
  }

  /// 設定を取得（存在しない場合はデフォルト設定を作成）
  Future<AppSettings> getSettings() async {
    final settingsBox = await box;
    
    var settings = settingsBox.get(_settingsKey);
    if (settings == null) {
      settings = AppSettings.defaults();
      await settingsBox.put(_settingsKey, settings);
    }
    
    return settings;
  }

  /// 設定を保存
  Future<void> saveSettings(AppSettings settings) async {
    final settingsBox = await box;
    await settingsBox.put(_settingsKey, settings);
  }

  /// 金曜通知の有効/無効を更新
  Future<AppSettings> updateFridayNotificationEnabled(bool enabled) async {
    final settings = await getSettings();
    settings.fridayNotificationEnabled = enabled;
    await saveSettings(settings);
    return settings;
  }

  /// 金曜通知の時刻を更新
  Future<AppSettings> updateFridayNotificationTime(int hour, int minute) async {
    final settings = await getSettings();
    settings.fridayNotificationHour = hour;
    settings.fridayNotificationMinute = minute;
    await saveSettings(settings);
    return settings;
  }

  /// 日曜通知の有効/無効を更新
  Future<AppSettings> updateSundayNotificationEnabled(bool enabled) async {
    final settings = await getSettings();
    settings.sundayNotificationEnabled = enabled;
    await saveSettings(settings);
    return settings;
  }

  /// 日曜通知の時刻を更新
  Future<AppSettings> updateSundayNotificationTime(int hour, int minute) async {
    final settings = await getSettings();
    settings.sundayNotificationHour = hour;
    settings.sundayNotificationMinute = minute;
    await saveSettings(settings);
    return settings;
  }

  /// 設定をデフォルトに戻す
  Future<AppSettings> resetToDefaults() async {
    final settings = AppSettings.defaults();
    await saveSettings(settings);
    return settings;
  }

  /// Boxを閉じる
  Future<void> close() async {
    await _box?.close();
    _box = null;
  }
}
