// =============================================================
// logic.dart
// タップゲームの「計算」だけを集めた純粋ロジック。
// 画面には触れないので、自動テストもしやすくなっています。
// =============================================================

// 進行状態
enum GameState { ready, playing, finished }

// 制限時間（秒）
const int timeLimitSec = 10;

// 連打速度（タップ/秒）。時間が0以下なら0扱い。
double tapsPerSecond(int count, double seconds) {
  if (seconds <= 0) return 0;
  return count / seconds;
}

// 連打速度に応じた評価コメント
String rankComment(double tps) {
  if (tps >= 10) return '神速！';
  if (tps >= 8) return 'すごい連打！';
  if (tps >= 6) return 'なかなか速い！';
  if (tps >= 4) return 'いい調子！';
  return 'もう少し！';
}
