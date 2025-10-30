import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import 'package:sparkleforge/theme.dart';
import 'package:sparkleforge/services/game_service.dart';
import 'package:sparkleforge/services/reward_service.dart';
import 'package:sparkleforge/widgets/currency_display.dart';
import 'package:sparkleforge/widgets/game_button.dart';
import 'package:sparkleforge/widgets/animated_dialog.dart';
import 'package:sparkleforge/screens/daily_reward_screen.dart';
import 'package:sparkleforge/screens/trophy_screen.dart';
import 'package:sparkleforge/screens/prize_machine_screen.dart';
import 'package:sparkleforge/screens/dress_screen.dart';
import 'package:sparkleforge/screens/level_screen.dart';
import 'package:sparkleforge/screens/rating_dialog.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _showBonusDialog = false;
  bool _showOfflineDialog = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _checkRewards();
    });
  }

  Future<void> _checkRewards() async {
    final rewardService = context.read<RewardService>();
    if (rewardService.offlineMinutes > 0) {
      setState(() => _showOfflineDialog = true);
    }
  }

  Future<void> _claimOfflineGift() async {
    final rewardService = context.read<RewardService>();
    final rewards = await rewardService.claimOfflineReward();
    setState(() => _showOfflineDialog = false);
    if (mounted) {
      _showRewardMessage('Offline Gift Claimed!', rewards);
    }
  }

  Future<void> _claimBonus() async {
    final rewardService = context.read<RewardService>();
    final rewards = await rewardService.claimBonusReward();
    setState(() => _showBonusDialog = false);
    if (mounted) {
      _showRewardMessage('Bonus Claimed!', rewards);
    }
  }

  void _showRewardMessage(String title, Map<String, int> rewards) {
    AnimatedGameDialog.show(
      context: context,
      title: title,
      titleColor: GameColors.pink,
      content: Column(
        children: [
          const Icon(Icons.card_giftcard, color: GameColors.yellow, size: 60),
          const SizedBox(height: 16),
          if (rewards['coins']! > 0)
            Text('🪙 ${rewards['coins']} Coins', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: GameColors.textDark)),
          if (rewards['gems']! > 0)
            Text('💎 ${rewards['gems']} Gems', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: GameColors.textDark)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final gameService = context.watch<GameService>();
    final rewardService = context.watch<RewardService>();

    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    _buildHeader(gameService),
                    const SizedBox(height: 24),
                    if (_showOfflineDialog) _buildOfflineGiftCard(),
                    if (_showBonusDialog) _buildBonusCard(),
                    const SizedBox(height: 16),
                    GameButton(
                      text: 'PLAY',
                      onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const LevelScreen())),
                      color: GameColors.green,
                      width: 200,
                      height: 65,
                    ).animate().scale(duration: 300.ms, delay: 200.ms),
                    const SizedBox(height: 24),
                    _buildBottomButtons(context),
                  ],
                ),
              ),
            ),
            _buildSideButtons(context),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(GameService gameService) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          decoration: BoxDecoration(
            color: GameColors.white,
            borderRadius: BorderRadius.circular(30),
            border: Border.all(color: GameColors.purple, width: 4),
          ),
          child: Text(
            'LEVEL ${gameService.currentLevel.toString().padLeft(2, '0')}',
            style: const TextStyle(
              color: GameColors.purple,
              fontSize: 22,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.5,
            ),
          ),
        ).animate().fadeIn(duration: 400.ms),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CurrencyDisplay(amount: gameService.coins, icon: Icons.monetization_on, color: GameColors.yellow),
            const SizedBox(width: 12),
            CurrencyDisplay(amount: gameService.gems, icon: Icons.diamond, color: GameColors.cyan),
          ],
        ).animate().fadeIn(duration: 400.ms, delay: 100.ms),
      ],
    );
  }

  Widget _buildOfflineGiftCard() {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: GameColors.cardBg,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: GameColors.pink, width: 4),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: GameColors.pink,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: GameColors.white, width: 3),
            ),
            child: const Text('OFFLINE GIFT', style: TextStyle(color: GameColors.white, fontSize: 16, fontWeight: FontWeight.bold)),
          ),
          const SizedBox(height: 16),
          const Icon(Icons.card_giftcard, color: GameColors.yellow, size: 60),
          const SizedBox(height: 12),
          GameButton(
            text: '×2',
            onPressed: _claimOfflineGift,
            color: GameColors.purple,
            width: 120,
            height: 45,
            icon: Icons.card_giftcard,
          ),
        ],
      ),
    ).animate().fadeIn(duration: 400.ms).slideY(begin: -0.2, end: 0);
  }

  Widget _buildBonusCard() {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: GameColors.cardBg,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: GameColors.cyan, width: 4),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: GameColors.cyan,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: GameColors.white, width: 3),
            ),
            child: const Text('BONUS', style: TextStyle(color: GameColors.white, fontSize: 16, fontWeight: FontWeight.bold)),
          ),
          const SizedBox(height: 16),
          const Text('❓❓', style: TextStyle(fontSize: 50)),
          const Icon(Icons.card_giftcard, color: GameColors.yellow, size: 50),
          const SizedBox(height: 12),
          GameButton(
            text: 'OPEN',
            onPressed: _claimBonus,
            color: GameColors.yellow,
            width: 140,
            height: 45,
          ),
        ],
      ),
    ).animate().fadeIn(duration: 400.ms).slideY(begin: -0.2, end: 0);
  }

  Widget _buildBottomButtons(BuildContext context) {
    return Wrap(
      alignment: WrapAlignment.center,
      spacing: 18,
      runSpacing: 14,
      children: [
        _buildIconButton(Icons.card_giftcard, 'BONUS', GameColors.cyan, () => setState(() => _showBonusDialog = true)),
        _buildIconButton(Icons.calendar_today, 'DAILY', GameColors.pink, () => Navigator.push(context, MaterialPageRoute(builder: (_) => const DailyRewardScreen()))),
        _buildIconButton(Icons.casino, 'PRIZE', GameColors.orange, () => Navigator.push(context, MaterialPageRoute(builder: (_) => const PrizeMachineScreen()))),
        _buildIconButton(Icons.checkroom, 'DRESS', GameColors.purple, () => Navigator.push(context, MaterialPageRoute(builder: (_) => const DressScreen()))),
        _buildIconButton(
          Icons.emoji_events,
          'TROPHY',
          GameColors.yellow,
          () => Navigator.push(context, MaterialPageRoute(builder: (_) => const TrophyScreen())),
          badge: true,
        ),
      ],
    ).animate().fadeIn(duration: 400.ms, delay: 300.ms);
  }

  Widget _buildIconButton(IconData icon, String label, Color color, VoidCallback onTap, {bool badge = false}) {
    return GestureDetector(
      onTap: onTap,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            width: 75,
            height: 75,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: GameColors.white, width: 4),
              boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.2), blurRadius: 6, offset: const Offset(0, 3))],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon, color: GameColors.white, size: 30),
                const SizedBox(height: 4),
                Text(label, style: const TextStyle(color: GameColors.white, fontSize: 10, fontWeight: FontWeight.bold)),
              ],
            ),
          ),
          if (badge)
            Positioned(
              top: -5,
              right: -5,
              child: Container(
                padding: const EdgeInsets.all(6),
                decoration: const BoxDecoration(color: Colors.red, shape: BoxShape.circle),
                child: const Text('NEW', style: TextStyle(color: GameColors.white, fontSize: 8, fontWeight: FontWeight.bold)),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildSideButtons(BuildContext context) {
    return Positioned(
      left: 8,
      top: 8,
      child: Column(
        children: [
          _buildSideIconButton(Icons.settings, GameColors.white),
          const SizedBox(height: 8),
          _buildSideIconButton(Icons.volume_up, GameColors.white),
          const SizedBox(height: 8),
          _buildSideIconButton(Icons.person, GameColors.white),
          const SizedBox(height: 8),
          _buildSideIconButton(Icons.info, GameColors.white, onTap: () {
            RatingDialog.show(context);
          }),
        ],
      ).animate().fadeIn(duration: 500.ms, delay: 400.ms).slideX(begin: -0.5, end: 0),
    );
  }

  Widget _buildSideIconButton(IconData icon, Color iconColor, {VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: GameColors.white.withValues(alpha: 0.3),
          shape: BoxShape.circle,
          border: Border.all(color: GameColors.white, width: 2),
        ),
        child: Icon(icon, color: iconColor, size: 22),
      ),
    );
  }
}
