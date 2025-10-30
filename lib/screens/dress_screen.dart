import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import 'package:sparkleforge/theme.dart';
import 'package:sparkleforge/services/customization_service.dart';

class DressScreen extends StatelessWidget {
  const DressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final customizationService = context.watch<CustomizationService>();

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: GameColors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('DRESS', style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1.5)),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Container(
                height: 150,
                decoration: BoxDecoration(
                  color: GameColors.cardBg,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: GameColors.purple, width: 4),
                ),
                child: const Center(
                  child: Icon(Icons.person, size: 100, color: GameColors.purple),
                ),
              ).animate().fadeIn(duration: 300.ms).scale(),
              const SizedBox(height: 24),
              Expanded(
                child: DefaultTabController(
                  length: 4,
                  child: Column(
                    children: [
                      TabBar(
                        labelColor: GameColors.white,
                        unselectedLabelColor: GameColors.white.withValues(alpha: 0.5),
                        indicatorColor: GameColors.yellow,
                        indicatorWeight: 4,
                        tabs: const [
                          Tab(icon: Icon(Icons.sports_baseball), text: 'HAT'),
                          Tab(icon: Icon(Icons.checkroom), text: 'SHIRT'),
                          Tab(icon: Icon(Icons.accessibility), text: 'PANTS'),
                          Tab(icon: Icon(Icons.sports_soccer), text: 'SHOES'),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Expanded(
                        child: TabBarView(
                          children: [
                            _buildItemGrid(customizationService, 'hat'),
                            _buildItemGrid(customizationService, 'shirt'),
                            _buildItemGrid(customizationService, 'pants'),
                            _buildItemGrid(customizationService, 'shoes'),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildItemGrid(CustomizationService service, String category) {
    final items = service.itemsByCategory(category);
    
    return GridView.builder(
      padding: const EdgeInsets.all(8),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 0.85,
      ),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        return GestureDetector(
          onTap: () async {
            if (item.isOwned) {
              await service.equipItem(item.id);
            } else {
              final success = await service.purchaseItem(item.id);
              if (success) {
                await service.equipItem(item.id);
              }
            }
          },
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: item.isEquipped ? GameColors.green : (item.isOwned ? GameColors.purple : GameColors.cardBg),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: item.isEquipped ? GameColors.white : GameColors.purple,
                width: item.isEquipped ? 4 : 3,
              ),
              boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.15), blurRadius: 4, offset: const Offset(0, 2))],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  _getCategoryIcon(category),
                  size: 50,
                  color: item.isOwned ? GameColors.white : GameColors.purple,
                ),
                const SizedBox(height: 12),
                Text(
                  item.name,
                  style: TextStyle(
                    color: item.isOwned ? GameColors.white : GameColors.textDark,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                if (!item.isOwned)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: item.currency == 'coins' ? GameColors.yellow : GameColors.cyan,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: GameColors.white, width: 2),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          item.currency == 'coins' ? Icons.monetization_on : Icons.diamond,
                          color: GameColors.white,
                          size: 16,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '${item.price}',
                          style: const TextStyle(color: GameColors.white, fontSize: 13, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  )
                else if (item.isEquipped)
                  const Icon(Icons.check_circle, color: GameColors.white, size: 24)
                else
                  const Text('Owned', style: TextStyle(color: GameColors.white, fontSize: 12)),
              ],
            ),
          ).animate().scale(duration: 200.ms, delay: (index * 50).ms),
        );
      },
    );
  }

  IconData _getCategoryIcon(String category) {
    switch (category) {
      case 'hat':
        return Icons.sports_baseball;
      case 'shirt':
        return Icons.checkroom;
      case 'pants':
        return Icons.accessibility;
      case 'shoes':
        return Icons.sports_soccer;
      default:
        return Icons.shopping_bag;
    }
  }
}
