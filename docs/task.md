## 完了

* Flutter（Web）プロジェクトの初期化（パッケージ名 `tapgame`）
* 判定ロジック（連打速度・評価コメント：純粋ロジック）
* ゲーム本体（最初のタップで開始・10秒タイマー・カウント・結果表示）
* `flutter analyze` クリア / テスト合格（widget＋ロジック）/ Webビルド成功

## メモ
* 起動: `run.bat` をダブルクリック（または `flutter run -d chrome`）
* 主要コード:
  * `lib/main.dart` … 入口・テーマ
  * `lib/game/logic.dart` … 連打速度・評価（純粋ロジック）
  * `lib/game/game_screen.dart` … 本体（タップ・タイマー・結果）
* テスト: `test/widget_test.dart` / `test/logic_test.dart`

## 未着手（Phase 4）
* [ ] 効果音・タップ時のエフェクト
* [ ] ハイスコア保存・時間の選択
* [ ] Web版最適化
