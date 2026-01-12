import 'package:hive/hive.dart';

part 'mood.g.dart';

/// 週末の気分
@HiveType(typeId: 3)
enum Mood {
  /// 😊 充実
  @HiveField(0)
  good,

  /// 😐 まあまあ
  @HiveField(1)
  neutral,

  /// 😢 イマイチ
  @HiveField(2)
  bad,
}

/// Mood拡張メソッド
extension MoodExtension on Mood {
  /// 絵文字を取得
  String get emoji {
    switch (this) {
      case Mood.good:
        return '😊';
      case Mood.neutral:
        return '😐';
      case Mood.bad:
        return '😢';
    }
  }

  /// ラベルを取得
  String get label {
    switch (this) {
      case Mood.good:
        return '充実';
      case Mood.neutral:
        return 'まあまあ';
      case Mood.bad:
        return 'イマイチ';
    }
  }

  /// 表示テキスト（絵文字+ラベル）
  String get displayText => '$emoji $label';
}
