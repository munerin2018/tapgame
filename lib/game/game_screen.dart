// =============================================================
// game_screen.dart
// タップゲームの本体（画面と進行）。
//   ・大きなボタンを連打。最初のタップで制限時間（10秒）スタート
//   ・時間内のタップ数を数え、終了後に「タップ/秒」と評価を表示
// 計算は logic.dart に分けています。
// =============================================================

import 'dart:async';

import 'package:flutter/material.dart';

import 'logic.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  GameState _state = GameState.ready;
  int _count = 0;
  double _remaining = timeLimitSec.toDouble();
  Timer? _timer;
  DateTime? _startedAt;

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  // タップされたとき
  void _onTap() {
    if (_state == GameState.finished) return;

    if (_state == GameState.ready) {
      _start(); // 最初のタップで開始
    }
    setState(() => _count++);
  }

  void _start() {
    _startedAt = DateTime.now();
    _count = 0;
    _state = GameState.playing;
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(milliseconds: 50), (_) {
      final elapsed =
          DateTime.now().difference(_startedAt!).inMilliseconds / 1000;
      setState(() {
        _remaining = (timeLimitSec - elapsed).clamp(0, timeLimitSec.toDouble());
        if (_remaining <= 0) {
          _state = GameState.finished;
          _timer?.cancel();
        }
      });
    });
  }

  void _reset() {
    _timer?.cancel();
    setState(() {
      _state = GameState.ready;
      _count = 0;
      _remaining = timeLimitSec.toDouble();
    });
  }

  @override
  Widget build(BuildContext context) {
    final tps = tapsPerSecond(_count, timeLimitSec.toDouble());

    return Scaffold(
      backgroundColor: const Color(0xFF12233A),
      body: SafeArea(
        child: Column(
          children: [
            _buildHud(),
            Expanded(child: _buildTapArea()),
            if (_state == GameState.finished) _buildResult(tps),
          ],
        ),
      ),
    );
  }

  Widget _buildHud() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text('タップ $_count',
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold)),
          Text('残り ${_remaining.ceil()} 秒',
              style: const TextStyle(color: Colors.amber, fontSize: 20)),
        ],
      ),
    );
  }

  Widget _buildTapArea() {
    final disabled = _state == GameState.finished;
    return Padding(
      padding: const EdgeInsets.all(20),
      child: GestureDetector(
        onTap: disabled ? null : _onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 60),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: disabled
                  ? [Colors.grey, Colors.grey.shade700]
                  : [const Color(0xFFFF7043), const Color(0xFFE53935)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(24),
          ),
          alignment: Alignment.center,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                _state == GameState.ready
                    ? Icons.touch_app
                    : Icons.ads_click,
                color: Colors.white,
                size: 64,
              ),
              const SizedBox(height: 12),
              Text(
                _state == GameState.ready
                    ? 'タップでスタート！'
                    : _state == GameState.playing
                        ? '連打！連打！'
                        : '時間切れ',
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildResult(double tps) {
    return Container(
      width: double.infinity,
      color: Colors.black.withValues(alpha: 0.3),
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Text('結果：$_count タップ（${tps.toStringAsFixed(1)} タップ/秒）',
              style: const TextStyle(color: Colors.white, fontSize: 16)),
          const SizedBox(height: 4),
          Text(rankComment(tps),
              style: const TextStyle(
                  color: Colors.amber,
                  fontSize: 18,
                  fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          ElevatedButton(
            onPressed: _reset,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.amber,
              foregroundColor: Colors.black,
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
              textStyle:
                  const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            child: const Text('もう一度'),
          ),
        ],
      ),
    );
  }
}
