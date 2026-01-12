# CLAUDE.md - Weekender 開発引き継ぎ情報

## 📋 プロジェクト概要

| 項目 | 内容 |
|------|------|
| アプリ名 | Weekender |
| サブタイトル | 週末やることリスト |
| 対象 | iOS / Android |
| 技術スタック | Flutter + Riverpod + Hive |
| デザインテーマ | サンセットリラックス（オレンジ系） |

## 🎯 アプリのコンセプト

週末を有意義に過ごすための計画・振り返りアプリ。

**解決する課題:**
- 平日に「週末これやろう」と思っても忘れる
- 休日になるとやる気が出ず寝て過ごす
- 週末が終わって「何もしなかった」と後悔する

## ✅ 実装完了

### Phase 1: 基盤構築
- [x] プロジェクト構成・フォルダ作成
- [x] pubspec.yaml（依存関係定義）
- [x] カラー定義（app_colors.dart）
- [x] テキストスタイル定義（app_text_styles.dart）
- [x] 定数定義（app_constants.dart）
- [x] テーマ設定（app_theme.dart）
- [x] 日付ユーティリティ（date_utils.dart）
- [x] 通知ユーティリティ（notification_utils.dart）

### Phase 2: データ層
- [x] Mood enum + アダプター
- [x] WeekendTask モデル + アダプター
- [x] StockItem モデル + アダプター
- [x] WeekendSummary モデル + アダプター
- [x] AppSettings モデル + アダプター
- [x] TaskRepository
- [x] StockRepository
- [x] SummaryRepository
- [x] SettingsRepository
- [x] 共通Providers

### Phase 3: 共通ウィジェット
- [x] AppButton（Primary/Secondary/Text/Delete）
- [x] AppCard（通常/セクション/破線/完了状態）
- [x] AppTextField / AppTextArea
- [x] ConfirmDialog
- [x] BottomNav

### Phase 4: 画面実装
- [x] main.dart / app.dart
- [x] ホーム画面（平日/休日モード）
- [x] カウントダウンセクション
- [x] プログレスセクション
- [x] タスクカード
- [x] 空状態プロンプト
- [x] ストックチップ
- [x] タスク追加/編集画面
- [x] ストック画面
- [x] 振り返りモーダル
- [x] 履歴画面
- [x] 履歴詳細画面
- [x] 設定画面

## 🔧 残タスク

### 実装
- [ ] 通知の初期化呼び出し（main.dartに追加）
- [ ] 通知設定変更時のスケジュール更新
- [ ] プライバシーポリシー画面
- [ ] お問い合わせ（メーラー起動）

### テスト・調整
- [ ] 動作確認
- [ ] エッジケーステスト
- [ ] アニメーション調整
- [ ] パフォーマンス最適化

### リリース準備
- [ ] アプリアイコン作成
- [ ] スプラッシュスクリーン
- [ ] スクリーンショット作成
- [ ] App Store説明文
- [ ] プライバシーポリシー

## 📁 ファイル構成

```
lib/
├── main.dart                 # エントリーポイント
├── app.dart                  # アプリウィジェット
├── core/
│   ├── constants/
│   │   ├── app_colors.dart
│   │   ├── app_text_styles.dart
│   │   └── app_constants.dart
│   ├── theme/
│   │   └── app_theme.dart
│   └── utils/
│       ├── date_utils.dart
│       └── notification_utils.dart
├── data/
│   ├── models/
│   │   ├── mood.dart (+.g.dart)
│   │   ├── weekend_task.dart (+.g.dart)
│   │   ├── stock_item.dart (+.g.dart)
│   │   ├── weekend_summary.dart (+.g.dart)
│   │   └── app_settings.dart (+.g.dart)
│   └── repositories/
│       ├── task_repository.dart
│       ├── stock_repository.dart
│       ├── summary_repository.dart
│       └── settings_repository.dart
├── features/
│   ├── home/
│   │   ├── home_screen.dart
│   │   ├── home_provider.dart
│   │   └── widgets/
│   │       ├── countdown_section.dart
│   │       ├── progress_section.dart
│   │       ├── task_card.dart
│   │       ├── empty_task_prompt.dart
│   │       └── stock_chips.dart
│   ├── task/
│   │   ├── task_edit_screen.dart
│   │   └── task_provider.dart
│   ├── stock/
│   │   ├── stock_screen.dart
│   │   └── stock_provider.dart
│   ├── review/
│   │   ├── review_modal.dart
│   │   └── review_provider.dart
│   ├── history/
│   │   ├── history_screen.dart
│   │   ├── history_detail_screen.dart
│   │   ├── history_provider.dart
│   │   └── widgets/
│   │       └── history_card.dart
│   └── settings/
│       ├── settings_screen.dart
│       └── settings_provider.dart
└── shared/
    ├── widgets/
    │   ├── app_button.dart
    │   ├── app_card.dart
    │   ├── app_text_field.dart
    │   ├── confirm_dialog.dart
    │   └── bottom_nav.dart
    └── providers/
        └── app_providers.dart
```

## 🎨 デザイントークン

### カラー
```dart
primary: #FF7043    // メインアクション
secondary: #FFAB91  // ボーダー、未選択
background: #FFF8F5 // 画面背景
surface: #FFFFFF    // カード背景
accent: #FFE0B2     // セクション背景
textPrimary: #3E2723
textSecondary: #8D6E63
success: #81C784    // 完了状態
```

### スペーシング
```dart
screenPaddingH: 20px
screenPaddingV: 16px
cardPadding: 16px
sectionPadding: 20px
cardSpacing: 10px
sectionSpacing: 20px
```

### 角丸
```dart
cardRadius: 12px
sectionRadius: 16px
buttonRadius: 24px
chipRadius: 20px
```

## 💡 開発時の注意点

1. **週末判定**: 土日を週末として判定。土曜日を基準日として使用。

2. **平日/休日モード**: ホーム画面は曜日によって表示を切り替え。

3. **振り返り**: 気分選択は必須、一言メモは任意。

4. **持ち越し**: 未達成タスクはデフォルトで全選択状態。

5. **Hiveアダプター**: `.g.dart`ファイルは手動作成済み。変更する場合は`build_runner`で再生成。

## 📞 連絡先

アプリ問い合わせ: appstake35@gmail.com

---

*最終更新: 2025年1月*
