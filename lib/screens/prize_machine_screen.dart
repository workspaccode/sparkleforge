import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import 'package:sparkleforge/theme.dart';
import 'package:sparkleforge/services/game_service.dart';
import 'package:sparkleforge/widgets/animated_dialog.dart';
import 'dart:math';

class PrizeMachineScreen extends StatefulWidget {
  const PrizeMachineScreen({super.key});

  @override
  State<PrizeMachineScreen> createState() => _PrizeMachineScreenState();
}

class _PrizeMachineScreenState extends State<PrizeMachineScreen> {
  int? _selectedIndex;
  bool _isOpening = false;

  final List<Map<String, dynamic>> _prizes = [
    {'type': 'chest', 'value': null},
    {'type': 'chest', 'value': null},
    {'type': 'reward', 'value': 70, 'icon': Icons.monetization_on},
    {'type': 'chest', 'value': null},
    {'type': 'reward', 'value': 20, 'icon': Icons.diamond},
    {'type': 'chest', 'value': null},
    {'type': 'chest', 'value': null},
    {'type': 'chest', 'value': null},
    {'type': 'chest', 'value': null},
  ];

  Future<void> _openChest(int index) async {
    if (_isOpening) return;
    setState(() {
      _isOpening = true;
      _selectedIndex = index;
    });

    await Future.delayed(const Duration(milliseconds: 800));

    final random = Random();
    final isWin = random.nextBool();
    final gameService = context.read<GameService>();

    if (isWin) {
      final coins = random.nextInt(100) + 50;
      await gameService.addCoins(coins);
      if (mounted) {
        AnimatedGameDialog.show(
          context: context,
          title: 'YOU WIN!',
          titleColor: GameColors.green,
          content: Column(
            children: [
              const Icon(Icons.emoji_events, color: GameColors.yellow, size: 60),
              const SizedBox(height: 16),
              Text('🪙 $coins Coins', style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: GameColors.textDark)),
            ],
          ),
        );
      }
    } else {
      if (mounted) {
        AnimatedGameDialog.show(
          context: context,
          title: 'TRY AGAIN!',
          titleColor: GameColors.orange,
          content: const Column(
            children: [
              Icon(Icons.sentiment_dissatisfied, color: GameColors.orange, size: 60),
              SizedBox(height: 16),
              Text('Better luck next time!', style: TextStyle(fontSize: 18, color: GameColors.textDark)),
            ],
          ),
        );
      }
    }

    setState(() {
      _isOpening = false;
      _selectedIndex = null;
    });
  }

  @override
  Widget build(BuildContext context) {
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
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                decoration: BoxDecoration(
                  color: GameColors.cyan,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: GameColors.white, width: 4),
                ),
                child: const Text(
                  'TOP PRIZE',
                  style: TextStyle(color: GameColors.white, fontSize: 18, fontWeight: FontWeight.bold, letterSpacing: 1.5),
                ),
              ).animate().fadeIn(duration: 300.ms).scale(),
              const SizedBox(height: 24),
              const Text(
                'PRIZE MACHINE',
                style: TextStyle(color: GameColors.white, fontSize: 22, fontWeight: FontWeight.bold, letterSpacing: 2),
              ).animate().fadeIn(duration: 400.ms, delay: 100.ms),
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
                  child: GridView.builder(
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                    ),
                    itemCount: _prizes.length,
                    itemBuilder: (context, index) => _buildPrizeBox(index),
                  ),
                ).animate().fadeIn(duration: 400.ms, delay: 200.ms).scale(),
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildKeyButton(Icons.vpn_key, '×3', GameColors.purple),
                ],
              ).animate().fadeIn(duration: 400.ms, delay: 300.ms),
              const SizedBox(height: 16),
              const Text(
                'SELECT A CHEST !',
                style: TextStyle(color: GameColors.white, fontSize: 16, fontWeight: FontWeight.bold, letterSpacing: 1.5),
              ).animate().fadeIn(duration: 400.ms, delay: 400.ms),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPrizeBox(int index) {
    final prize = _prizes[index];
    final isSelected = _selectedIndex == index;
    final isChest = prize['type'] == 'chest';

    return GestureDetector(
      onTap: isChest && !_isOpening ? () => _openChest(index) : null,
      child: Container(
        decoration: BoxDecoration(
          color: isChest ? GameColors.purple.withValues(alpha: 0.3) : GameColors.purple,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: GameColors.white, width: 3),
          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.15), blurRadius: 4, offset: const Offset(0, 2))],
        ),
        child: isChest
            ? const Icon(Icons.inbox, color: GameColors.purple, size: 50)
            : Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(prize['icon'] as IconData, color: GameColors.yellow, size: 40),
                  const SizedBox(height: 4),
                  Text(
                    '${prize['value']}',
                    style: const TextStyle(color: GameColors.white, fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
      ).animate(target: isSelected ? 1 : 0).shake(duration: 500.ms),
    ).animate().scale(duration: 200.ms, delay: (index * 50).ms);
  }

  Widget _buildKeyButton(IconData icon, String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(25),
        border: Border.all(color: GameColors.white, width: 3),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.2), blurRadius: 6, offset: const Offset(0, 3))],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: GameColors.yellow, size: 28),
          const SizedBox(width: 8),
          Text(
            text,
            style: const TextStyle(color: GameColors.white, fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
