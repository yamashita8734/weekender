# Weekender - AI参照用プロジェクト仕様書

> このファイルはAIアシスタントがプロジェクトを理解するための包括的な参照資料です。

---

## 1. プロジェクト概要

```yaml
アプリ名: Weekender
サブタイトル: 週末やることリスト
バージョン: 1.0.0
プラットフォーム: iOS / Android
技術スタック: Flutter 3.x + Riverpod + Hive
デザインテーマ: サンセットリラックス（オレンジ系暖色）
連絡先: appstake35@gmail.com
```

### コンセプト
週末を有意義に過ごすための計画・振り返りアプリ。

### ターゲットユーザー
- 平日忙しく、週末をダラダラ過ごしがちな社会人
- 「週末何もしなかった」と後悔しがちな人

### 解決する課題
1. 平日に「週末これやろう」と思っても忘れる
2. 休日になるとやる気が出ず寝て過ごす
3. 週末が終わって「何もしなかった」と後悔する

### ソリューション
1. 事前にやりたいことをリスト化（推奨3〜5個）
2. 金曜に通知でリマインド
3. 日曜に振り返りを促し達成感を得る
4. 達成率を可視化してモチベーション維持

---

## 2. 機能一覧

### コア機能
| 機能 | 説明 | 実装状態 |
|------|------|----------|
| 週末リスト作成 | 今週末にやりたいことを登録 | ✅ 完了 |
| チェック | 達成したらチェック（カード全体タップ対応） | ✅ 完了 |
| 任意メモ | タスクに一言メモを追加 | ✅ 完了 |
| 次回持ち越し | 未達成タスクを来週に移動 | ✅ 完了 |
| 週末ふりかえり | 達成数・気分・一言コメントを記録 | ✅ 完了 |

### サブ機能
| 機能 | 説明 | 実装状態 |
|------|------|----------|
| やりたいことストック | 平日に思いついたアイデアをメモ | ✅ 完了 |
| 金曜通知 | リスト作成を促す | ✅ 完了 |
| 日曜通知 | 振り返りを促す | ✅ 完了 |
| 達成率履歴 | 過去の週末の達成率・気分を一覧表示 | ✅ 完了 |

### MVP後の拡張候補
| 機能 | 優先度 | 状態 |
|------|--------|------|
| 有料テーマ/レイアウトカスタマイズ | 高 | 未着手 |
| テンプレート機能 | 中 | 未着手 |
| 祝日対応 | 中 | 未着手 |
| ウィジェット | 中 | 未着手 |
| カテゴリ分け | 低 | 未着手 |

---

## 3. 画面構成

### 画面一覧
```
1. ホーム画面（平日モード）- カウントダウン、計画作成
2. ホーム画面（休日モード）- プログレス、チェックリスト
3. タスク追加/編集画面 - タスク入力フォーム
4. ストック画面 - いつかやりたいことリスト
5. 履歴画面 - 過去の週末達成履歴
6. 履歴詳細画面 - 特定週末の詳細
7. 設定画面 - 通知設定、データ管理
8. 振り返りモーダル - 週末の振り返り入力
```

### 3.1 ホーム画面（平日モード）
**表示条件**: 月曜〜金曜

**構成要素**:
- ヘッダー: アプリ名「Weekender」
- カウントダウンセクション: 「あと X 日」（数字は48px太字）
- 週末日付範囲: 「1/18(土) - 1/19(日)」
- タスクリスト: 今週末のタスク一覧
- ストックチップ: ストックからタップで追加
- FAB: タスク追加ボタン

**空状態**:
- タスクなし: 「週末の予定を立てよう！やりたいことを3〜5個がおすすめ」
- ストックなし: 「まだストックがありません + アイデアを追加」

### 3.2 ホーム画面（休日モード）
**表示条件**: 土曜〜日曜

**構成要素**:
- ヘッダー: 「🎉 週末だ！」+ 日付範囲
- プログレスセクション: 達成状況（X/Y達成）+ プログレスバー
- 振り返るボタン
- タスクリスト: チェック可能なタスク一覧
- FAB: タスク追加ボタン

**タスクカード仕様**:
- 完了タスク: 緑ボーダー、タイトル取り消し線
- 未完了タスク: 通常ボーダー
- メモ表示: 休日モードでのみ表示

### 3.3 振り返りモーダル
**表示タイミング**: 日曜通知タップ時 or 振り返るボタンタップ時

**構成要素**:
1. 達成サマリー: X/Y達成 + プログレスバー + パーセント
2. タスク一覧: 完了（✓）/ 未完了（✗）のリスト
3. 気分選択: 😊充実 / 😐まあまあ / 😢イマイチ（必須）
4. 一言メモ: 任意入力
5. 持ち越し選択: 未達成タスクをチェックで来週に追加（デフォルト全選択）
6. 完了ボタン

### 3.4 タスク追加/編集画面
**構成要素**:
- タイトル入力: 必須
- メモ入力: 任意
- ストックチップ: タップでタイトルに反映
- 保存ボタン
- 削除ボタン: 編集時のみ表示

### 3.5 ストック画面
**構成要素**:
- 説明テキスト: 「いつかやりたいこと / タップで今週末に追加」
- ストックリスト: スワイプで削除可能
- FAB: ストック追加ボタン

**操作**:
- タップ: 確認ダイアログ → 今週末タスクに追加
- 左スワイプ: 削除確認 → 削除

### 3.6 履歴画面
**構成要素**:
- 履歴カードリスト: 日付範囲、気分、達成率

**カード表示例**: 「1/11-12 😊充実 4/5達成 80%」

### 3.7 設定画面
**構成要素**:
- 通知セクション
  - 金曜通知: ON/OFF + 時刻設定（デフォルト18:00）
  - 日曜通知: ON/OFF + 時刻設定（デフォルト20:00）
- アプリセクション
  - データを削除
- その他セクション
  - プライバシーポリシー
  - お問い合わせ
  - バージョン

---

## 4. データモデル

### 4.1 WeekendTask（週末タスク）
```dart
class WeekendTask {
  String id;           // UUID
  String title;        // タスクタイトル（必須）
  String? memo;        // メモ（任意）
  bool isCompleted;    // 完了フラグ
  DateTime createdAt;  // 作成日時
  DateTime weekendDate; // 週末日（土曜日基準）
}
```

### 4.2 StockItem（ストック）
```dart
class StockItem {
  String id;           // UUID
  String title;        // タイトル
  DateTime createdAt;  // 作成日時
}
```

### 4.3 WeekendSummary（週末サマリー）
```dart
class WeekendSummary {
  String id;                    // UUID
  DateTime weekendDate;         // 週末日（土曜日基準）
  int totalTasks;               // 総タスク数
  int completedTasks;           // 完了タスク数
  Mood mood;                    // 気分
  String? comment;              // 一言コメント（任意）
  List<String> taskTitles;      // 全タスクタイトル
  List<String> completedTaskTitles; // 完了タスクタイトル
  DateTime createdAt;           // 作成日時
}
```

### 4.4 Mood（気分）
```dart
enum Mood {
  good,    // 😊 充実
  neutral, // 😐 まあまあ
  bad,     // 😢 イマイチ
}
```

### 4.5 AppSettings（設定）
```dart
class AppSettings {
  bool fridayNotificationEnabled;   // 金曜通知有効
  int fridayNotificationHour;       // 金曜通知時（デフォルト18）
  int fridayNotificationMinute;     // 金曜通知分（デフォルト0）
  bool sundayNotificationEnabled;   // 日曜通知有効
  int sundayNotificationHour;       // 日曜通知時（デフォルト20）
  int sundayNotificationMinute;     // 日曜通知分（デフォルト0）
}
```

---

## 5. 週末判定ロジック

### 週末の定義
- 土曜日（Saturday）と日曜日（Sunday）

### 基準日
- 土曜日を週末の基準日として使用
- タスクは`weekendDate`に土曜日の日付を保存

### 判定ロジック
```dart
// 週末かどうか
bool isWeekend() {
  final weekday = DateTime.now().weekday;
  return weekday == DateTime.saturday || weekday == DateTime.sunday;
}

// 今週末の土曜日を取得
DateTime getThisWeekendSaturday() {
  final now = DateTime.now();
  final weekday = now.weekday;
  
  if (weekday == DateTime.saturday) return today;
  if (weekday == DateTime.sunday) return yesterday;
  return nextSaturday; // 平日の場合
}

// 週末までの残り日数
int daysUntilWeekend() {
  if (isWeekend()) return 0;
  return DateTime.saturday - now.weekday;
}
```

---

## 6. デザインシステム

### 6.1 カラーパレット
```dart
// Primary
primary: #FF7043      // メインアクション、強調、アクティブ
secondary: #FFAB91    // ボーダー、未選択状態

// Background
background: #FFF8F5   // 画面背景
surface: #FFFFFF      // カード、モーダル背景
accent: #FFE0B2       // セクション背景、ハイライト

// Text
textPrimary: #3E2723  // 見出し、本文
textSecondary: #8D6E63 // 補足テキスト、プレースホルダー

// Semantic
success: #81C784      // 完了状態、チェックマーク
error: #E57373        // エラー、削除

// Gradient
primaryGradient: #FF7043 → #FFAB91  // ボタン、プログレスバー
```

### 6.2 タイポグラフィ
```dart
appTitle:        20px, Bold (700)      // アプリタイトル
heading:         18px, Bold (700)      // 見出し
sectionTitle:    15px, SemiBold (600)  // セクションタイトル
body:            15px, Medium (500)    // 本文
caption:         13px, Regular (400)   // 補足テキスト
label:           12px, Regular (400)   // ラベル
navLabel:        10px, Regular (400)   // ナビラベル
countdownNumber: 48px, ExtraBold (800) // カウントダウン数字
```

### 6.3 スペーシング
```dart
screenPaddingH: 20px   // 画面パディング（水平）
screenPaddingV: 16px   // 画面パディング（垂直）
cardPadding: 16px      // カード内パディング
sectionPadding: 20px   // セクション内パディング
cardSpacing: 10px      // カード間スペース
sectionSpacing: 20px   // セクション間スペース
chipSpacing: 8px       // チップ間スペース
```

### 6.4 角丸
```dart
cardRadius: 12px       // カード
sectionRadius: 16px    // セクション
buttonRadius: 24px     // ボタン（通常）
buttonRadiusSmall: 10px // ボタン（カード内）
chipRadius: 20px       // チップ
checkboxRadius: 6px    // チェックボックス
navItemRadius: 12px    // ナビゲーションアイテム
```

### 6.5 その他
```dart
checkboxSize: 22px     // チェックボックスサイズ
minTapSize: 44px       // 最小タップ領域
fabSize: 56px          // FABサイズ
fabRadius: 16px        // FAB角丸
```

---

## 7. 通知設計

### 金曜通知
```yaml
タイミング: 毎週金曜日
デフォルト時刻: 18:00
タイトル: Weekender
本文: 今週末は何する？🎉
タップ時: アプリ起動（ホーム画面）
```

### 日曜通知
```yaml
タイミング: 毎週日曜日
デフォルト時刻: 20:00
タイトル: Weekender
本文: 週末どうだった？振り返ろう✨
タップ時: アプリ起動 → 振り返りモーダル表示
```

---

## 8. ファイル構成

```
lib/
├── main.dart                          # エントリーポイント
├── app.dart                           # アプリ・タブナビゲーション
│
├── core/
│   ├── constants/
│   │   ├── app_colors.dart            # カラー定義
│   │   ├── app_text_styles.dart       # テキストスタイル
│   │   └── app_constants.dart         # 定数
│   ├── theme/
│   │   └── app_theme.dart             # ThemeData
│   └── utils/
│       ├── date_utils.dart            # 日付ユーティリティ
│       └── notification_utils.dart    # 通知ユーティリティ
│
├── data/
│   ├── models/
│   │   ├── mood.dart                  # 気分enum
│   │   ├── weekend_task.dart          # タスクモデル
│   │   ├── stock_item.dart            # ストックモデル
│   │   ├── weekend_summary.dart       # サマリーモデル
│   │   ├── app_settings.dart          # 設定モデル
│   │   └── *.g.dart                   # Hiveアダプター
│   └── repositories/
│       ├── task_repository.dart       # タスクCRUD
│       ├── stock_repository.dart      # ストックCRUD
│       ├── summary_repository.dart    # サマリーCRUD
│       └── settings_repository.dart   # 設定管理
│
├── features/
│   ├── home/
│   │   ├── home_screen.dart           # ホーム画面
│   │   ├── home_provider.dart         # ホームProvider
│   │   └── widgets/
│   │       ├── countdown_section.dart # カウントダウン
│   │       ├── progress_section.dart  # プログレス
│   │       ├── task_card.dart         # タスクカード
│   │       ├── empty_task_prompt.dart # 空状態
│   │       └── stock_chips.dart       # ストックチップ
│   ├── task/
│   │   ├── task_edit_screen.dart      # タスク編集画面
│   │   └── task_provider.dart         # タスクProvider
│   ├── stock/
│   │   ├── stock_screen.dart          # ストック画面
│   │   └── stock_provider.dart        # ストックProvider
│   ├── review/
│   │   ├── review_modal.dart          # 振り返りモーダル
│   │   └── review_provider.dart       # 振り返りProvider
│   ├── history/
│   │   ├── history_screen.dart        # 履歴画面
│   │   ├── history_detail_screen.dart # 履歴詳細画面
│   │   ├── history_provider.dart      # 履歴Provider
│   │   └── widgets/
│   │       └── history_card.dart      # 履歴カード
│   └── settings/
│       ├── settings_screen.dart       # 設定画面
│       └── settings_provider.dart     # 設定Provider
│
└── shared/
    ├── widgets/
    │   ├── app_button.dart            # ボタン
    │   ├── app_card.dart              # カード
    │   ├── app_text_field.dart        # テキストフィールド
    │   ├── confirm_dialog.dart        # 確認ダイアログ
    │   └── bottom_nav.dart            # ボトムナビ
    └── providers/
        └── app_providers.dart         # 共通Provider
```

---

## 9. 状態管理

### Provider一覧
| Provider | 種類 | 用途 |
|----------|------|------|
| `homeProvider` | StateNotifier | ホーム画面の状態管理 |
| `taskEditProvider` | StateNotifier.family | タスク編集画面（taskIdで識別） |
| `stockProvider` | StateNotifier | ストック画面の状態管理 |
| `reviewProvider` | StateNotifier | 振り返りモーダルの状態管理 |
| `historyProvider` | StateNotifier | 履歴画面の状態管理 |
| `settingsProvider` | StateNotifier | 設定画面の状態管理 |
| `currentTabProvider` | StateProvider | 現在選択中のタブ |
| `taskRepositoryProvider` | Provider | TaskRepository |
| `stockRepositoryProvider` | Provider | StockRepository |
| `summaryRepositoryProvider` | Provider | SummaryRepository |
| `settingsRepositoryProvider` | Provider | SettingsRepository |

### 状態更新フロー
```
ユーザー操作 → Notifier.method() → Repository.update() → state更新 → UI再描画
```

---

## 10. 依存パッケージ

```yaml
dependencies:
  flutter_riverpod: ^2.4.0     # 状態管理
  hive: ^2.2.3                 # ローカルDB
  hive_flutter: ^1.1.0         # Hive Flutter対応
  flutter_local_notifications: ^16.0.0  # 通知
  timezone: ^0.9.2             # タイムゾーン
  intl: ^0.18.0                # 日付フォーマット
  uuid: ^4.2.1                 # UUID生成

dev_dependencies:
  hive_generator: ^2.0.1       # Hiveアダプター生成
  build_runner: ^2.4.0         # コード生成
```

---

## 11. 残タスク

### 高優先度
| タスク | 状態 | 備考 |
|--------|------|------|
| 通知初期化の呼び出し追加 | 未着手 | main.dartに追加 |
| 通知設定変更時のスケジュール更新 | 未着手 | SettingsProviderに追加 |

### 中優先度
| タスク | 状態 | 備考 |
|--------|------|------|
| アプリアイコン作成 | 未着手 | |
| スプラッシュスクリーン | 未着手 | |
| 動作確認・テスト | 未着手 | |

### 低優先度
| タスク | 状態 | 備考 |
|--------|------|------|
| プライバシーポリシー画面 | 未着手 | |
| お問い合わせ（メーラー起動） | 未着手 | url_launcher使用 |
| アニメーション調整 | 未着手 | |

---

## 12. 設計上の決定事項

### 決定済み
| 項目 | 決定内容 | 理由 |
|------|----------|------|
| デザインテーマ | サンセットリラックス | 温かみ、金曜夕方のワクワク感 |
| タスク推奨数 | 3〜5個 | 達成可能で満足感を得やすい |
| 週末基準日 | 土曜日 | 日曜深夜の扱いを明確化 |
| 持ち越しデフォルト | 全選択 | ユーザーが選択解除する方式 |
| パーセント表示 | プログレス内のみ | リストでは「X/Y達成」形式 |
| 完了タスク処理 | そのまま表示 | 3-5個想定のため分離不要 |

### 保留中
| 項目 | 検討内容 |
|------|----------|
| 振り返りボタン表示タイミング | 土曜控えめ、日曜強調（将来対応） |
| 祝日対応 | 土日以外の祝日も週末扱いにするか |

---

## 13. App Store申請情報

```yaml
アプリ名: Weekender
サブタイトル: 週末やることリスト
カテゴリ: ライフスタイル / 仕事効率化
年齢制限: 4+
価格: 無料
```

### キーワード
```
週末,休日,やること,リスト,タスク,計画,プランナー,習慣,目標,達成,振り返り
```

### スクリーンショット構成
1. ホーム画面（平日）+ 「週末、何する？」
2. ホーム画面（休日）+ 「達成を記録しよう」
3. 振り返りモーダル + 「週末を振り返る」
4. ストック画面 + 「アイデアをストック」
5. 履歴画面 + 「成長を実感」

---

## 14. 開発コマンド

```bash
# 依存関係インストール
flutter pub get

# Hiveアダプター生成（モデル変更時）
flutter pub run build_runner build --delete-conflicting-outputs

# 実行
flutter run

# ビルド（iOS）
flutter build ios --release

# ビルド（Android）
flutter build apk --release
```

---

*最終更新: 2025年1月*
