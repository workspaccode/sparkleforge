import 'package:flutter/foundation.dart';
import 'package:sparkleforge/models/dress_item_model.dart';
import 'package:sparkleforge/services/storage_service.dart';
import 'package:sparkleforge/services/game_service.dart';

class CustomizationService extends ChangeNotifier {
  final StorageService _storage = StorageService();
  final GameService _gameService;
  List<DressItemModel> _items = [];

  CustomizationService(this._gameService);

  List<DressItemModel> get items => _items;
  List<DressItemModel> get ownedItems => _items.where((i) => i.isOwned).toList();
  List<DressItemModel> itemsByCategory(String category) => _items.where((i) => i.category == category).toList();

  Future<void> initialize() async {
    await _loadItems();
    notifyListeners();
  }

  Future<void> _loadItems() async {
    final data = await _storage.getDressItems();
    if (data.isNotEmpty) {
      try {
        _items = data.map((e) => DressItemModel.fromJson(e)).toList();
        return;
      } catch (e) {
        // Continue to create defaults
      }
    }
    _createDefaultItems();
  }

  void _createDefaultItems() {
    final now = DateTime.now();
    _items = [
      DressItemModel(id: 'hat_1', name: 'Red Cap', category: 'hat', price: 100, currency: 'coins', isOwned: true, isEquipped: false, createdAt: now, updatedAt: now),
      DressItemModel(id: 'hat_2', name: 'Blue Hat', category: 'hat', price: 150, currency: 'coins', isOwned: false, isEquipped: false, createdAt: now, updatedAt: now),
      DressItemModel(id: 'hat_3', name: 'Crown', category: 'hat', price: 50, currency: 'gems', isOwned: false, isEquipped: false, createdAt: now, updatedAt: now),
      DressItemModel(id: 'shirt_1', name: 'Green Shirt', category: 'shirt', price: 200, currency: 'coins', isOwned: true, isEquipped: false, createdAt: now, updatedAt: now),
      DressItemModel(id: 'shirt_2', name: 'Purple Shirt', category: 'shirt', price: 250, currency: 'coins', isOwned: false, isEquipped: false, createdAt: now, updatedAt: now),
      DressItemModel(id: 'shirt_3', name: 'Royal Robe', category: 'shirt', price: 75, currency: 'gems', isOwned: false, isEquipped: false, createdAt: now, updatedAt: now),
      DressItemModel(id: 'pants_1', name: 'Blue Jeans', category: 'pants', price: 150, currency: 'coins', isOwned: true, isEquipped: false, createdAt: now, updatedAt: now),
      DressItemModel(id: 'pants_2', name: 'Sport Pants', category: 'pants', price: 180, currency: 'coins', isOwned: false, isEquipped: false, createdAt: now, updatedAt: now),
      DressItemModel(id: 'shoes_1', name: 'Sneakers', category: 'shoes', price: 120, currency: 'coins', isOwned: true, isEquipped: false, createdAt: now, updatedAt: now),
      DressItemModel(id: 'shoes_2', name: 'Boots', category: 'shoes', price: 40, currency: 'gems', isOwned: false, isEquipped: false, createdAt: now, updatedAt: now),
    ];
  }

  Future<void> _saveItems() async {
    final data = _items.map((i) => i.toJson()).toList();
    await _storage.saveDressItems(data);
  }

  Future<bool> purchaseItem(String itemId) async {
    final index = _items.indexWhere((i) => i.id == itemId);
    if (index == -1) return false;

    final item = _items[index];
    if (item.isOwned) return false;

    bool success = false;
    if (item.currency == 'coins') {
      success = await _gameService.spendCoins(item.price);
    } else {
      success = await _gameService.spendGems(item.price);
    }

    if (success) {
      _items[index] = item.copyWith(isOwned: true, updatedAt: DateTime.now());
      await _saveItems();
      notifyListeners();
    }

    return success;
  }

  Future<void> equipItem(String itemId) async {
    final index = _items.indexWhere((i) => i.id == itemId);
    if (index == -1) return;

    final item = _items[index];
    if (!item.isOwned) return;

    for (int i = 0; i < _items.length; i++) {
      if (_items[i].category == item.category) {
        _items[i] = _items[i].copyWith(isEquipped: false);
      }
    }

    _items[index] = item.copyWith(isEquipped: true, updatedAt: DateTime.now());
    await _saveItems();
    notifyListeners();
  }
}
