import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:sparkleforge/theme.dart';

class GameProgressBar extends StatelessWidget {
  final double progress;
  final Color color;
  final double height;

  const GameProgressBar({
    super.key,
    required this.progress,
    this.color = GameColors.cyan,
    this.height = 24,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      decoration: BoxDecoration(
        color: GameColors.white.withValues(alpha: 0.3),
        borderRadius: BorderRadius.circular(height / 2),
        border: Border.all(color: GameColors.white, width: 2),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(height / 2),
        child: Stack(
          children: [
            Container(
              width: double.infinity,
              height: height,
              color: Colors.transparent,
            ),
            FractionallySizedBox(
              widthFactor: progress.clamp(0.0, 1.0),
              child: Container(
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(height / 2),
                ),
              ).animate().scaleX(
                duration: 500.ms,
                curve: Curves.easeOut,
                alignment: Alignment.centerLeft,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
