import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:sparkleforge/theme.dart';
import 'package:sparkleforge/screens/home_screen.dart';
import 'package:provider/provider.dart';
import 'package:sparkleforge/services/game_service.dart';
import 'package:sparkleforge/services/achievement_service.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // After first frame, update daily streak and related achievements
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      try {
        final gameService = context.read<GameService>();
        final achievementService = context.read<AchievementService>();
        await gameService.updateLoginStreak();
        final streak = gameService.currentUser?.loginStreak ?? 0;
        await achievementService.checkDailyAchievements(streak);
      } catch (_) {
        // ignore initialization errors
      }
    });
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const HomeScreen()),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [GameColors.purple, GameColors.purpleDark],
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'GAME',
              style: TextStyle(
                fontSize: 70,
                fontWeight: FontWeight.w900,
                color: GameColors.yellow,
                letterSpacing: 4,
                shadows: [
                  Shadow(
                    color: GameColors.white.withValues(alpha: 0.5),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
            ).animate().fadeIn(duration: 600.ms).slideY(begin: -0.3, end: 0),
            Text(
              'NAME',
              style: TextStyle(
                fontSize: 70,
                fontWeight: FontWeight.w900,
                color: GameColors.white,
                letterSpacing: 4,
                shadows: [
                  Shadow(
                    color: GameColors.purple.withValues(alpha: 0.8),
                    blurRadius: 15,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
            ).animate().fadeIn(duration: 600.ms, delay: 200.ms).slideY(begin: 0.3, end: 0),
            const SizedBox(height: 60),
            Text(
              'LOADING ......',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: GameColors.white.withValues(alpha: 0.7),
                letterSpacing: 2,
              ),
            ).animate(onPlay: (controller) => controller.repeat()).fadeIn(duration: 800.ms).then().fadeOut(duration: 800.ms),
          ],
        ),
      ),
    );
  }
}
