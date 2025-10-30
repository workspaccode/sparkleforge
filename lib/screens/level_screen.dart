import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import 'package:sparkleforge/theme.dart';
import 'package:sparkleforge/services/game_service.dart';
import 'package:sparkleforge/widgets/game_button.dart';
import 'package:sparkleforge/widgets/progress_bar.dart';
import 'package:sparkleforge/widgets/currency_display.dart';
import 'package:sparkleforge/screens/win_screen.dart';
import 'package:sparkleforge/screens/lose_screen.dart';
import 'dart:math';

class LevelScreen extends StatefulWidget {
  const LevelScreen({super.key});

  @override
  State<LevelScreen> createState() => _LevelScreenState();
}

class _LevelScreenState extends State<LevelScreen> {
  double _progress = 0.0;
  int _score = 0;
  bool _isPlaying = false;
  final Random _random = Random();

  void _startGame() {
    setState(() {
      _isPlaying = true;
      _progress = 0.0;
      _score = 0;
    });

    Future.delayed(const Duration(milliseconds: 100), () {
      _simulateGameplay();
    });
  }

  void _simulateGameplay() {
    if (!_isPlaying || !mounted) return;

    setState(() {
      _progress += 0.1;
      _score += _random.nextInt(100) + 50;
    });

    if (_progress >= 1.0) {
      _completeLevel(true);
    } else {
      Future.delayed(const Duration(milliseconds: 800), _simulateGameplay);
    }
  }

  void _completeLevel(bool won) {
    setState(() => _isPlaying = false);
    
    if (won) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => WinScreen(score: _score)),
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => LoseScreen(score: _score)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final gameService = context.watch<GameService>();

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    icon: const Icon(Icons.close, color: GameColors.white, size: 30),
                    onPressed: () => Navigator.pop(context),
                  ),
                  Row(
                    children: [
                      CurrencyDisplay(amount: gameService.coins, icon: Icons.monetization_on, color: GameColors.yellow),
                      const SizedBox(width: 8),
                      CurrencyDisplay(amount: gameService.gems, icon: Icons.diamond, color: GameColors.cyan),
                    ],
                  ),
                ],
              ).animate().fadeIn(duration: 300.ms),
              const SizedBox(height: 24),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                      decoration: BoxDecoration(
                        color: GameColors.white,
                        borderRadius: BorderRadius.circular(25),
                        border: Border.all(color: GameColors.purple, width: 4),
                      ),
                      child: Text(
                        'LEVEL ${gameService.currentLevel}',
                        style: const TextStyle(
                          color: GameColors.purple,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.5,
                        ),
                      ),
                    ).animate().fadeIn(duration: 400.ms).scale(),
                    const SizedBox(height: 40),
                    if (_isPlaying) ...[
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          color: GameColors.cardBg,
                          borderRadius: BorderRadius.circular(24),
                          border: Border.all(color: GameColors.purple, width: 4),
                        ),
                        child: Column(
                          children: [
                            Text(
                              'SCORE: $_score',
                              style: const TextStyle(
                                color: GameColors.purple,
                                fontSize: 32,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 20),
                            GameProgressBar(progress: _progress, color: GameColors.green),
                            const SizedBox(height: 16),
                            Text(
                              '${(_progress * 100).toInt()}%',
                              style: const TextStyle(
                                color: GameColors.purple,
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ).animate().fadeIn(duration: 400.ms).scale(),
                      const SizedBox(height: 40),
                      _buildMotivationalText().animate(onPlay: (controller) => controller.repeat()).fadeIn(duration: 1000.ms).then().fadeOut(duration: 1000.ms),
                    ] else ...[
                      const Icon(Icons.play_circle_filled, size: 120, color: GameColors.white).animate().scale(duration: 500.ms),
                      const SizedBox(height: 40),
                      GameButton(
                        text: 'START',
                        onPressed: _startGame,
                        color: GameColors.green,
                        width: 200,
                        height: 60,
                      ).animate().fadeIn(duration: 400.ms, delay: 200.ms).scale(),
                    ],
                  ],
                ),
              ),
              _buildControlButtons().animate().fadeIn(duration: 400.ms, delay: 300.ms),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMotivationalText() {
    final texts = ['SUCCESS!!!', 'GOOD!!!', 'WAOUH!!!', 'AWESOME!!!', 'AMAZING!!!'];
    final text = texts[_random.nextInt(texts.length)];
    
    return Text(
      text,
      style: const TextStyle(
        color: GameColors.yellow,
        fontSize: 36,
        fontWeight: FontWeight.w900,
        letterSpacing: 2,
        shadows: [
          Shadow(color: GameColors.white, blurRadius: 10, offset: Offset(0, 2)),
        ],
      ),
    );
  }

  Widget _buildControlButtons() {
    return Wrap(
      spacing: 16,
      runSpacing: 16,
      alignment: WrapAlignment.center,
      children: [
        _buildRoundButton(Icons.close, GameColors.pink, () => _completeLevel(false)),
        _buildRoundButton(Icons.check, GameColors.green, () {}),
        _buildRoundButton(Icons.settings, GameColors.orange, () {}),
        _buildRoundButton(Icons.home, GameColors.cyan, () => Navigator.pop(context)),
        _buildRoundButton(Icons.replay, GameColors.yellow, () => _startGame()),
        _buildRoundButton(Icons.list, GameColors.purple, () {}),
      ],
    );
  }

  Widget _buildRoundButton(IconData icon, Color color, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 50,
        height: 50,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
          border: Border.all(color: GameColors.white, width: 3),
          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.2), blurRadius: 4, offset: const Offset(0, 2))],
        ),
        child: Icon(icon, color: GameColors.white, size: 26),
      ),
    );
  }
}
