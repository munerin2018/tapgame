// タップで数が増えることを確認する簡単なテストです。
// （タイマーを使うので、最後に画面を差し替えて止めます）

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:tapgame/main.dart';

void main() {
  testWidgets('タップするとカウントが増える', (WidgetTester tester) async {
    await tester.pumpWidget(const TapGameApp());
    await tester.pump();

    expect(find.text('タップ 0'), findsOneWidget);

    // 大きなタップ領域をタップ
    await tester.tap(find.text('タップでスタート！'));
    await tester.pump();

    expect(find.text('タップ 1'), findsOneWidget);

    // 後片付け：タイマーを止める
    await tester.pumpWidget(const SizedBox());
  });
}
