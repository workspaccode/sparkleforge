import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:sparkleforge/theme.dart';
import 'package:sparkleforge/widgets/game_button.dart';

class RatingDialog extends StatefulWidget {
  const RatingDialog({super.key});

  @override
  State<RatingDialog> createState() => _RatingDialogState();

  static Future<void> show(BuildContext context) {
    return showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) => const RatingDialog(),
    );
  }
}

class _RatingDialogState extends State<RatingDialog> {
  int _selectedStars = 0;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: GameColors.cardBg,
          borderRadius: BorderRadius.circular(30),
          border: Border.all(color: GameColors.purple, width: 6),
          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.3), blurRadius: 20, offset: const Offset(0, 10))],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              '😍',
              style: TextStyle(fontSize: 60),
            ).animate().scale(duration: 400.ms, curve: Curves.elasticOut),
            const SizedBox(height: 16),
            const Text(
              'LOVE THE GAME ?',
              style: TextStyle(color: GameColors.purple, fontSize: 18, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            const Text(
              'GIVE US A STAR RATING',
              style: TextStyle(color: GameColors.textDark, fontSize: 14, fontWeight: FontWeight.w500),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(5, (index) {
                return GestureDetector(
                  onTap: () => setState(() => _selectedStars = index + 1),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: Icon(
                      index < _selectedStars ? Icons.star : Icons.star_border,
                      color: _getStarColor(index),
                      size: 40,
                    ).animate(target: _selectedStars > index ? 1 : 0).scale(duration: 200.ms),
                  ),
                );
              }),
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Expanded(
                  child: GameButton(
                    text: 'YES',
                    onPressed: () => Navigator.pop(context),
                    color: GameColors.green,
                    height: 45,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: GameButton(
                    text: 'NO',
                    onPressed: () => Navigator.pop(context),
                    color: GameColors.pink,
                    height: 45,
                  ),
                ),
              ],
            ),
          ],
        ),
      ).animate().scale(duration: 300.ms, curve: Curves.elasticOut),
    );
  }

  Color _getStarColor(int index) {
    if (_selectedStars == 0) return GameColors.yellow;
    
    final colors = [
      GameColors.yellow,
      GameColors.yellow,
      GameColors.orange,
      GameColors.orange,
      GameColors.pink,
    ];
    
    return index < _selectedStars ? colors[index] : GameColors.textDark.withValues(alpha: 0.3);
  }
}
