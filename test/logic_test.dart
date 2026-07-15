// 判定ロジック（logic.dart）の自動テストです。

import 'package:flutter_test/flutter_test.dart';

import 'package:tapgame/game/logic.dart';

void main() {
  group('連打速度', () {
    test('50回 / 10秒 = 5.0', () {
      expect(tapsPerSecond(50, 10), 5.0);
    });
    test('時間0なら0', () {
      expect(tapsPerSecond(10, 0), 0);
    });
  });

  group('評価コメント', () {
    test('速いほど高評価', () {
      expect(rankComment(10), '神速！');
      expect(rankComment(3), 'もう少し！');
    });
  });
}
