import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest.dart' as tz_data;
import '../constants/app_constants.dart';

/// 通知ユーティリティ
class NotificationUtils {
  NotificationUtils._();

  static final FlutterLocalNotificationsPlugin _notifications =
      FlutterLocalNotificationsPlugin();

  static const _channelId = 'weekender_channel';
  static const _channelName = 'Weekender通知';
  static const _channelDescription = '週末リマインダー通知';

  static const _fridayNotificationId = 1;
  static const _sundayNotificationId = 2;

  /// 通知の初期化
  static Future<void> initialize() async {
    // タイムゾーンの初期化
    tz_data.initializeTimeZones();

    // Android設定
    const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');

    // iOS設定
    const iosSettings = DarwinInitializationSettings(
      requestAlertPermission: false,
      requestBadgePermission: false,
      requestSoundPermission: false,
    );

    const initSettings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );

    await _notifications.initialize(
      initSettings,
      onDidReceiveNotificationResponse: _onNotificationTapped,
    );
  }

  /// 通知タップ時のコールバック
  static void _onNotificationTapped(NotificationResponse response) {
    // アプリを開く（必要に応じて特定の画面に遷移）
  }

  /// 通知権限をリクエスト
  static Future<bool> requestPermission() async {
    // iOS
    final iosPlugin = _notifications
        .resolvePlatformSpecificImplementation<
            IOSFlutterLocalNotificationsPlugin>();
    if (iosPlugin != null) {
      final result = await iosPlugin.requestPermissions(
        alert: true,
        badge: true,
        sound: true,
      );
      return result ?? false;
    }

    // Android
    final androidPlugin = _notifications
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>();
    if (androidPlugin != null) {
      final result = await androidPlugin.requestNotificationsPermission();
      return result ?? false;
    }

    return false;
  }

  /// 金曜日の通知をスケジュール
  static Future<void> scheduleFridayNotification({
    required int hour,
    required int minute,
  }) async {
    await _cancelNotification(_fridayNotificationId);

    final nextFriday = _getNextWeekday(DateTime.friday, hour, minute);

    await _notifications.zonedSchedule(
      _fridayNotificationId,
      AppConstants.fridayNotificationTitle,
      AppConstants.fridayNotificationBody,
      tz.TZDateTime.from(nextFriday, tz.local),
      NotificationDetails(
        android: AndroidNotificationDetails(
          _channelId,
          _channelName,
          channelDescription: _channelDescription,
          importance: Importance.high,
          priority: Priority.high,
        ),
        iOS: const DarwinNotificationDetails(
          presentAlert: true,
          presentBadge: true,
          presentSound: true,
        ),
      ),
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      uiLocalNotificationDateInterpretation:
          UILocalNotificationDateInterpretation.absoluteTime,
      matchDateTimeComponents: DateTimeComponents.dayOfWeekAndTime,
    );
  }

  /// 日曜日の通知をスケジュール
  static Future<void> scheduleSundayNotification({
    required int hour,
    required int minute,
  }) async {
    await _cancelNotification(_sundayNotificationId);

    final nextSunday = _getNextWeekday(DateTime.sunday, hour, minute);

    await _notifications.zonedSchedule(
      _sundayNotificationId,
      AppConstants.sundayNotificationTitle,
      AppConstants.sundayNotificationBody,
      tz.TZDateTime.from(nextSunday, tz.local),
      NotificationDetails(
        android: AndroidNotificationDetails(
          _channelId,
          _channelName,
          channelDescription: _channelDescription,
          importance: Importance.high,
          priority: Priority.high,
        ),
        iOS: const DarwinNotificationDetails(
          presentAlert: true,
          presentBadge: true,
          presentSound: true,
        ),
      ),
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      uiLocalNotificationDateInterpretation:
          UILocalNotificationDateInterpretation.absoluteTime,
      matchDateTimeComponents: DateTimeComponents.dayOfWeekAndTime,
    );
  }

  /// 金曜日の通知をキャンセル
  static Future<void> cancelFridayNotification() async {
    await _cancelNotification(_fridayNotificationId);
  }

  /// 日曜日の通知をキャンセル
  static Future<void> cancelSundayNotification() async {
    await _cancelNotification(_sundayNotificationId);
  }

  /// すべての通知をキャンセル
  static Future<void> cancelAllNotifications() async {
    await _notifications.cancelAll();
  }

  /// 特定の通知をキャンセル
  static Future<void> _cancelNotification(int id) async {
    await _notifications.cancel(id);
  }

  /// 次の指定曜日の日時を取得
  static DateTime _getNextWeekday(int weekday, int hour, int minute) {
    final now = DateTime.now();
    var daysUntil = weekday - now.weekday;
    
    if (daysUntil < 0) {
      daysUntil += 7;
    } else if (daysUntil == 0) {
      // 今日が指定曜日の場合
      final scheduledTime = DateTime(now.year, now.month, now.day, hour, minute);
      if (scheduledTime.isBefore(now)) {
        daysUntil = 7; // 来週
      }
    }

    return DateTime(
      now.year,
      now.month,
      now.day + daysUntil,
      hour,
      minute,
    );
  }

  /// 保留中の通知を取得
  static Future<List<PendingNotificationRequest>> getPendingNotifications() async {
    return await _notifications.pendingNotificationRequests();
  }
}
