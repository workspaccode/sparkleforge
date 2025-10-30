import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import 'package:sparkleforge/theme.dart';
import 'package:sparkleforge/services/achievement_service.dart';
import 'package:sparkleforge/widgets/game_button.dart';
import 'package:sparkleforge/widgets/progress_bar.dart';
import 'package:sparkleforge/services/ad_service.dart';

class TrophyScreen extends StatelessWidget {
  const TrophyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final achievementService = context.watch<AchievementService>();

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: GameColors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                decoration: BoxDecoration(
                  color: GameColors.white,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: GameColors.purple, width: 4),
                ),
                child: const Text(
                  'LEVEL 01',
                  style: TextStyle(color: GameColors.purple, fontSize: 20, fontWeight: FontWeight.bold, letterSpacing: 1.2),
                ),
              ).animate().fadeIn(duration: 300.ms),
              const SizedBox(height: 24),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: GameColors.cardBg,
                    borderRadius: BorderRadius.circular(30),
                    border: Border.all(color: GameColors.purple, width: 6),
                    boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.2), blurRadius: 10, offset: const Offset(0, 5))],
                  ),
                  child: Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                        decoration: BoxDecoration(
                          color: GameColors.purple,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: GameColors.white, width: 3),
                        ),
                        child: const Text('TROPHY', style: TextStyle(color: GameColors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                      ),
                      const SizedBox(height: 24),
                      Expanded(
                        child: ListView.builder(
                          itemCount: achievementService.achievements.length,
                          itemBuilder: (context, index) {
                            final achievement = achievementService.achievements[index];
                            return _buildAchievementCard(achievement, index).animate().fadeIn(duration: 300.ms, delay: (index * 50).ms).slideX(begin: 0.2, end: 0);
                          },
                        ),
                      ),
                    ],
                  ),
                ).animate().fadeIn(duration: 400.ms, delay: 100.ms).scale(),
              ),
              const SizedBox(height: 16),
              GameButton(
                text: 'PLAY',
                onPressed: () => Navigator.pop(context),
                color: GameColors.green,
                width: 180,
              ).animate().fadeIn(duration: 400.ms, delay: 200.ms),
              const SizedBox(height: 12),
              // Banner ad (mobile shows real ad; web shows a safe preview placeholder)
             // AdService.instance.showBannerAd;
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAchievementCard(achievement, int index) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: GameColors.cyan,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: GameColors.white, width: 3),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.15), blurRadius: 4, offset: const Offset(0, 2))],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  achievement.title.toUpperCase(),
                  style: const TextStyle(color: GameColors.white, fontSize: 14, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                Text(
                  achievement.description,
                  style: TextStyle(color: GameColors.white.withValues(alpha: 0.9), fontSize: 12),
                ),
                const SizedBox(height: 8),
                GameProgressBar(progress: achievement.progress, color: GameColors.white, height: 20),
                const SizedBox(height: 4),
                Text(
                  '${achievement.currentValue}/${achievement.targetValue}',
                  style: const TextStyle(color: GameColors.white, fontSize: 11, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Column(
            children: [
              Icon(
                achievement.isUnlocked ? Icons.emoji_events : Icons.lock,
                color: GameColors.yellow,
                size: 32,
              ),
              const SizedBox(height: 8),
              Builder(
                builder: (context) {
                  return InkWell(
                    onTap: achievement.isUnlocked
                        ? null
                        : () async {
                            final rewarded = await AdService.instance.showRewardedAd(context: context);
                            if (rewarded) {
                              final service = Provider.of<AchievementService>(context, listen: false);
                              final remaining = (achievement.targetValue - achievement.currentValue).clamp(0, achievement.targetValue);
                              await service.updateProgress(achievement.id, remaining);
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text('Achievement skipped via ad!')),
                              );
                            }
                          },
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: achievement.isUnlocked ? Colors.grey : GameColors.orange,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: GameColors.white, width: 2),
                      ),
                      child: const Text(
                        'SKIP',
                        style: TextStyle(color: GameColors.white, fontSize: 11, fontWeight: FontWeight.bold),
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
          const SizedBox(width: 8),
          Column(
            children: [
              const Icon(Icons.diamond, color: GameColors.white, size: 24),
              Text(
                '${achievement.rewardGems}',
                style: const TextStyle(color: GameColors.white, fontSize: 14, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
