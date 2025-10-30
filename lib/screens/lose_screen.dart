import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import 'package:sparkleforge/theme.dart';
import 'package:sparkleforge/services/game_service.dart';
import 'package:sparkleforge/widgets/game_button.dart';

class LoseScreen extends StatelessWidget {
  final int score;

  const LoseScreen({super.key, required this.score});

  @override
  Widget build(BuildContext context) {
    final gameService = context.watch<GameService>();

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
                    child: const Icon(
                      Icons.star_border,
                      color: GameColors.white,
                      size: 60,
                    ).animate(delay: (index * 200).ms).fadeIn(duration: 400.ms),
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
                        'LEVEL ${gameService.currentLevel}',
                        style: const TextStyle(color: GameColors.white, fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'FAILED !',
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
                            '$score',
                            style: const TextStyle(color: GameColors.purple, fontSize: 36, fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    GameButton(
                      text: 'CONTINUE',
                      onPressed: () => Navigator.of(context).popUntil((route) => route.isFirst),
                      color: GameColors.green,
                      width: 200,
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
