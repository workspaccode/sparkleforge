import 'package:flutter/foundation.dart';
import 'package:sparkleforge/models/user_model.dart';
import 'package:sparkleforge/services/storage_service.dart';

class GameService extends ChangeNotifier {
  final StorageService _storage = StorageService();
  UserModel? _currentUser;

  UserModel? get currentUser => _currentUser;
  int get coins => _currentUser?.coins ?? 0;
  int get gems => _currentUser?.gems ?? 0;
  int get currentLevel => _currentUser?.currentLevel ?? 1;
  int get totalScore => _currentUser?.totalScore ?? 0;

  Future<void> initialize() async {
    final userData = await _storage.getUser();
    if (userData != null) {
      try {
        _currentUser = UserModel.fromJson(userData);
      } catch (e) {
        await _createDefaultUser();
      }
    } else {
      await _createDefaultUser();
    }
    notifyListeners();
  }

  Future<void> _createDefaultUser() async {
    _currentUser = UserModel(
      id: 'user_1',
      name: 'Player',
      coins: 1251,
      gems: 251,
      currentLevel: 1,
      totalScore: 0,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
      loginStreak: 0,
    );
    await _saveUser();
  }

  Future<void> _saveUser() async {
    if (_currentUser != null) {
      await _storage.saveUser(_currentUser!.toJson());
    }
  }

  Future<void> addCoins(int amount) async {
    if (_currentUser == null) return;
    _currentUser = _currentUser!.copyWith(
      coins: _currentUser!.coins + amount,
      updatedAt: DateTime.now(),
    );
    await _saveUser();
    notifyListeners();
  }

  Future<void> addGems(int amount) async {
    if (_currentUser == null) return;
    _currentUser = _currentUser!.copyWith(
      gems: _currentUser!.gems + amount,
      updatedAt: DateTime.now(),
    );
    await _saveUser();
    notifyListeners();
  }

  Future<bool> spendCoins(int amount) async {
    if (_currentUser == null || _currentUser!.coins < amount) return false;
    _currentUser = _currentUser!.copyWith(
      coins: _currentUser!.coins - amount,
      updatedAt: DateTime.now(),
    );
    await _saveUser();
    notifyListeners();
    return true;
  }

  Future<bool> spendGems(int amount) async {
    if (_currentUser == null || _currentUser!.gems < amount) return false;
    _currentUser = _currentUser!.copyWith(
      gems: _currentUser!.gems - amount,
      updatedAt: DateTime.now(),
    );
    await _saveUser();
    notifyListeners();
    return true;
  }

  Future<void> addScore(int score) async {
    if (_currentUser == null) return;
    _currentUser = _currentUser!.copyWith(
      totalScore: _currentUser!.totalScore + score,
      updatedAt: DateTime.now(),
    );
    await _saveUser();
    notifyListeners();
  }

  Future<void> completeLevel(int levelScore, int coinsEarned) async {
    if (_currentUser == null) return;
    _currentUser = _currentUser!.copyWith(
      currentLevel: _currentUser!.currentLevel + 1,
      totalScore: _currentUser!.totalScore + levelScore,
      coins: _currentUser!.coins + coinsEarned,
      updatedAt: DateTime.now(),
    );
    await _saveUser();
    notifyListeners();
  }

  Future<void> updateLoginStreak() async {
    if (_currentUser == null) return;
    final lastLogin = _currentUser!.lastLoginDate;
    final now = DateTime.now();
    int newStreak = _currentUser!.loginStreak;

    if (lastLogin != null) {
      final daysDifference = now.difference(lastLogin).inDays;
      if (daysDifference == 1) {
        newStreak++;
      } else if (daysDifference > 1) {
        newStreak = 1;
      }
    } else {
      newStreak = 1;
    }

    _currentUser = _currentUser!.copyWith(
      lastLoginDate: now,
      loginStreak: newStreak,
      updatedAt: now,
    );
    await _saveUser();
    notifyListeners();
  }
}
