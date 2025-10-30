import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import 'package:sparkleforge/theme.dart';
import 'package:sparkleforge/services/game_service.dart';
import 'package:sparkleforge/widgets/game_button.dart';
import 'package:sparkleforge/services/achievement_service.dart';

class WinScreen extends StatefulWidget {
  final int score;

  const WinScreen({super.key, required this.score});

  @override
  State<WinScreen> createState() => _WinScreenState();
}

class _WinScreenState extends State<WinScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _completeLevel();
    });
  }

  Future<void> _completeLevel() async {
    final gameService = context.read<GameService>();
    final coinsEarned = (widget.score / 100).round();
    await gameService.completeLevel(widget.score, coinsEarned);
    // Update achievements based on level completion and totals
    try {
      final achievementService = context.read<AchievementService>();
      await achievementService.checkLevelAchievements(1);
      await achievementService.checkCoinAchievements(gameService.coins);
      await achievementService.checkGemAchievements(gameService.gems);
    } catch (_) {
      // ignore update errors
    }
  }

  @override
  Widget build(BuildContext context) {
    final gameService = context.watch<GameService>();
    final coinsEarned = (widget.score / 100).round();

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  3,
                  (index) => Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: Icon(
                      index == 1 ? Icons.star : Icons.star_border,
                      color: GameColors.yellow,
                      size: 60,
                    ).animate(delay: (index * 200).ms).scale(duration: 400.ms, curve: Curves.elasticOut),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(32),
                decoration: BoxDecoration(
                  color: GameColors.cardBg,
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(color: GameColors.pink, width: 6),
                  boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.2), blurRadius: 15, offset: const Offset(0, 8))],
                ),
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                      decoration: BoxDecoration(
                        color: GameColors.pink,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: GameColors.white, width: 4),
                      ),
                      child: Text(
                        'LEVEL ${gameService.currentLevel - 1}',
                        style: const TextStyle(color: GameColors.white, fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'COMPLETE',
                      style: TextStyle(
                        color: GameColors.pink,
                        fontSize: 32,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 2,
                      ),
                    ),
                    const SizedBox(height: 24),
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: GameColors.cyan.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Column(
                        children: [
                          const Text('SCORE', style: TextStyle(color: GameColors.cyan, fontSize: 16, fontWeight: FontWeight.bold)),
                          const SizedBox(height: 8),
                          Text(
                            '${widget.score}',
                            style: const TextStyle(color: GameColors.purple, fontSize: 36, fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: GameColors.yellow.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Column(
                        children: [
                          const Text('REWARD', style: TextStyle(color: GameColors.orange, fontSize: 16, fontWeight: FontWeight.bold)),
                          const SizedBox(height: 8),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(Icons.monetization_on, color: GameColors.yellow, size: 28),
                              const SizedBox(width: 8),
                              Text(
                                '$coinsEarned',
                                style: const TextStyle(color: GameColors.purple, fontSize: 28, fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    GameButton(
                      text: 'OK',
                      onPressed: () => Navigator.of(context).popUntil((route) => route.isFirst),
                      color: GameColors.purple,
                      width: 150,
                    ),
                  ],
                ),
              ).animate().scale(duration: 500.ms, curve: Curves.elasticOut),
            ],
          ),
        ),
      ),
    );
  }
}
