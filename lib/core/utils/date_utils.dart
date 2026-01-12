import 'package:intl/intl.dart';

/// 日付関連のユーティリティ
class DateUtils {
  DateUtils._();

  /// 今日が週末かどうか
  static bool isWeekend([DateTime? date]) {
    final targetDate = date ?? DateTime.now();
    final weekday = targetDate.weekday;
    return weekday == DateTime.saturday || weekday == DateTime.sunday;
  }

  /// 今日が金曜日かどうか
  static bool isFriday([DateTime? date]) {
    final targetDate = date ?? DateTime.now();
    return targetDate.weekday == DateTime.friday;
  }

  /// 今日が日曜日かどうか
  static bool isSunday([DateTime? date]) {
    final targetDate = date ?? DateTime.now();
    return targetDate.weekday == DateTime.sunday;
  }

  /// 今週末の土曜日を取得
  /// - 土曜日の場合: 今日
  /// - 日曜日の場合: 昨日（今週末の土曜）
  /// - 平日の場合: 次の土曜日
  static DateTime getThisWeekendSaturday([DateTime? date]) {
    final now = date ?? DateTime.now();
    final weekday = now.weekday;

    if (weekday == DateTime.saturday) {
      return DateTime(now.year, now.month, now.day);
    }

    if (weekday == DateTime.sunday) {
      return DateTime(now.year, now.month, now.day - 1);
    }

    // 平日の場合は次の土曜日
    final daysUntilSaturday = DateTime.saturday - weekday;
    return DateTime(now.year, now.month, now.day + daysUntilSaturday);
  }

  /// 次の週末の土曜日を取得（来週）
  static DateTime getNextWeekendSaturday([DateTime? date]) {
    final thisWeekend = getThisWeekendSaturday(date);
    return thisWeekend.add(const Duration(days: 7));
  }

  /// 週末までの残り日数
  /// - 土日の場合: 0
  /// - 平日の場合: 土曜日までの日数
  static int daysUntilWeekend([DateTime? date]) {
    final now = date ?? DateTime.now();
    final weekday = now.weekday;

    if (weekday == DateTime.saturday || weekday == DateTime.sunday) {
      return 0;
    }

    return DateTime.saturday - weekday;
  }

  /// 週末の日付範囲を文字列で取得
  /// 例: "1/18(土) - 1/19(日)"
  static String formatWeekendDateRange(DateTime saturday) {
    final sunday = saturday.add(const Duration(days: 1));
    return '${saturday.month}/${saturday.day}(土) - ${sunday.month}/${sunday.day}(日)';
  }

  /// 週末の日付範囲を短い形式で取得
  /// 例: "1/18-19"
  static String formatWeekendDateRangeShort(DateTime saturday) {
    final sunday = saturday.add(const Duration(days: 1));
    if (saturday.month == sunday.month) {
      return '${saturday.month}/${saturday.day}-${sunday.day}';
    }
    return '${saturday.month}/${saturday.day}-${sunday.month}/${sunday.day}';
  }

  /// 日付を "M/d" 形式でフォーマット
  static String formatDate(DateTime date) {
    return DateFormat('M/d').format(date);
  }

  /// 日付を "M/d(E)" 形式でフォーマット（曜日付き）
  static String formatDateWithWeekday(DateTime date) {
    final weekdays = ['月', '火', '水', '木', '金', '土', '日'];
    final weekdayStr = weekdays[date.weekday - 1];
    return '${date.month}/${date.day}($weekdayStr)';
  }

  /// 日付を "yyyy/M/d" 形式でフォーマット
  static String formatDateFull(DateTime date) {
    return DateFormat('yyyy/M/d').format(date);
  }

  /// 時刻を "H:mm" 形式でフォーマット
  static String formatTime(int hour, int minute) {
    return '${hour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')}';
  }

  /// 同じ週末かどうかを判定
  static bool isSameWeekend(DateTime date1, DateTime date2) {
    final saturday1 = getThisWeekendSaturday(date1);
    final saturday2 = getThisWeekendSaturday(date2);
    return saturday1.year == saturday2.year &&
        saturday1.month == saturday2.month &&
        saturday1.day == saturday2.day;
  }

  /// 同じ日かどうかを判定
  static bool isSameDay(DateTime date1, DateTime date2) {
    return date1.year == date2.year &&
        date1.month == date2.month &&
        date1.day == date2.day;
  }

  /// 日付の開始時刻（0:00:00）を取得
  static DateTime startOfDay(DateTime date) {
    return DateTime(date.year, date.month, date.day);
  }

  /// 日付の終了時刻（23:59:59）を取得
  static DateTime endOfDay(DateTime date) {
    return DateTime(date.year, date.month, date.day, 23, 59, 59);
  }
}
