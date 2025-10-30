import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import 'package:sparkleforge/theme.dart';
import 'package:sparkleforge/services/reward_service.dart';
import 'package:sparkleforge/widgets/game_button.dart';
import 'package:sparkleforge/widgets/animated_dialog.dart';

class DailyRewardScreen extends StatelessWidget {
  const DailyRewardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final rewardService = context.watch<RewardService>();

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
                        child: const Text('DAILY REWARD', style: TextStyle(color: GameColors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                      ),
                      const SizedBox(height: 24),
                      Expanded(
                        child: GridView.builder(
                          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 3,
                            crossAxisSpacing: 12,
                            mainAxisSpacing: 12,
                            childAspectRatio: 0.8,
                          ),
                          itemCount: rewardService.dailyRewards.length,
                          itemBuilder: (context, index) {
                            final reward = rewardService.dailyRewards[index];
                            final isCurrentDay = index == rewardService.currentDay - 1;
                            return _buildRewardCard(context, reward, isCurrentDay, index);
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
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRewardCard(BuildContext context, reward, bool isCurrentDay, int index) {
    final canClaim = isCurrentDay && context.read<RewardService>().canClaimDaily;
    final bgColor = reward.isClaimed ? GameColors.cyan : (isCurrentDay ? GameColors.pink : GameColors.cyan);

    return GestureDetector(
      onTap: canClaim ? () => _claimReward(context) : null,
      child: Container(
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: GameColors.white, width: 3),
          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.2), blurRadius: 4, offset: const Offset(0, 2))],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: GameColors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                'DAY ${reward.day}',
                style: TextStyle(color: bgColor, fontSize: 12, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 8),
            if (reward.gems > 0)
              const Icon(Icons.diamond, color: GameColors.white, size: 30)
            else
              const Icon(Icons.monetization_on, color: GameColors.yellow, size: 30),
            const SizedBox(height: 4),
            Text(
              'x${reward.gems > 0 ? reward.gems : reward.coins}',
              style: const TextStyle(color: GameColors.white, fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            if (canClaim)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: GameColors.yellow,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: GameColors.white, width: 2),
                ),
                child: const Text('OPEN', style: TextStyle(color: GameColors.white, fontSize: 11, fontWeight: FontWeight.bold)),
              )
            else if (reward.isClaimed)
              const Icon(Icons.check_circle, color: GameColors.white, size: 20),
          ],
        ),
      ).animate().scale(duration: 200.ms, delay: (index * 50).ms),
    );
  }

  Future<void> _claimReward(BuildContext context) async {
    final rewardService = context.read<RewardService>();
    final reward = await rewardService.claimDailyReward();
    if (reward != null && context.mounted) {
      AnimatedGameDialog.show(
        context: context,
        title: 'Day ${reward.day} Reward!',
        titleColor: GameColors.pink,
        content: Column(
          children: [
            const Icon(Icons.card_giftcard, color: GameColors.yellow, size: 60),
            const SizedBox(height: 16),
            if (reward.coins > 0)
              Text('🪙 ${reward.coins} Coins', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: GameColors.textDark)),
            if (reward.gems > 0)
              Text('💎 ${reward.gems} Gems', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: GameColors.textDark)),
          ],
        ),
      );
    }
  }
}
