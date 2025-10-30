import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:sparkleforge/theme.dart';

class AnimatedGameDialog extends StatelessWidget {
  final String title;
  final Widget content;
  final Color titleColor;
  final VoidCallback? onClose;

  const AnimatedGameDialog({
    super.key,
    required this.title,
    required this.content,
    this.titleColor = GameColors.cyan,
    this.onClose,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      child: Container(
        constraints: const BoxConstraints(maxWidth: 350),
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: GameColors.cardBg,
          borderRadius: BorderRadius.circular(30),
          border: Border.all(color: GameColors.white, width: 6),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.3),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (onClose != null)
              Align(
                alignment: Alignment.topRight,
                child: GestureDetector(
                  onTap: onClose,
                  child: Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: titleColor,
                      shape: BoxShape.circle,
                      border: Border.all(color: GameColors.white, width: 3),
                    ),
                    child: const Icon(Icons.close, color: GameColors.white, size: 20),
                  ),
                ),
              ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              decoration: BoxDecoration(
                color: titleColor,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: GameColors.white, width: 3),
              ),
              child: Text(
                title.toUpperCase(),
                style: const TextStyle(
                  color: GameColors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.2,
                ),
              ),
            ),
            const SizedBox(height: 20),
            content,
          ],
        ),
      ).animate().scale(duration: 300.ms, curve: Curves.elasticOut),
    );
  }

  static Future<T?> show<T>({
    required BuildContext context,
    required String title,
    required Widget content,
    Color titleColor = GameColors.cyan,
    bool barrierDismissible = true,
  }) {
    return showDialog<T>(
      context: context,
      barrierDismissible: barrierDismissible,
      builder: (context) => AnimatedGameDialog(
        title: title,
        content: content,
        titleColor: titleColor,
        onClose: barrierDismissible ? () => Navigator.pop(context) : null,
      ),
    );
  }
}
