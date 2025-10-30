import 'package:flutter/foundation.dart';
import 'package:sparkleforge/models/achievement_model.dart';
import 'package:sparkleforge/services/storage_service.dart';
import 'package:sparkleforge/services/game_service.dart';

class AchievementService extends ChangeNotifier {
  final StorageService _storage = StorageService();
  final GameService _gameService;
  List<AchievementModel> _achievements = [];

  AchievementService(this._gameService);

  List<AchievementModel> get achievements => _achievements;
  List<AchievementModel> get unlockedAchievements => _achievements.where((a) => a.isUnlocked).toList();
  int get totalAchievements => _achievements.length;
  int get unlockedCount => unlockedAchievements.length;

  Future<void> initialize() async {
    await _loadAchievements();
    notifyListeners();
  }

  Future<void> _loadAchievements() async {
    final data = await _storage.getAchievements();
    if (data.isNotEmpty) {
      try {
        _achievements = data.map((e) => AchievementModel.fromJson(e)).toList();
        return;
      } catch (e) {
        // Continue to create defaults
      }
    }
    _createDefaultAchievements();
  }

  void _createDefaultAchievements() {
    final now = DateTime.now();
    _achievements = [
      AchievementModel(
        id: 'ach_1',
        title: 'First Steps',
        description: 'Complete 10 levels',
        targetValue: 10,
        currentValue: 0,
        rewardGems: 10,
        isUnlocked: false,
        createdAt: now,
        updatedAt: now,
      ),
      AchievementModel(
        id: 'ach_2',
        title: 'Coin Collector',
        description: 'Collect 5000 coins',
        targetValue: 5000,
        currentValue: 1251,
        rewardGems: 15,
        isUnlocked: false,
        createdAt: now,
        updatedAt: now,
      ),
      AchievementModel(
        id: 'ach_3',
        title: 'Gem Hunter',
        description: 'Collect 500 gems',
        targetValue: 500,
        currentValue: 251,
        rewardGems: 25,
        isUnlocked: false,
        createdAt: now,
        updatedAt: now,
      ),
      AchievementModel(
        id: 'ach_4',
        title: 'Level Master',
        description: 'Complete 50 levels',
        targetValue: 50,
        currentValue: 0,
        rewardGems: 50,
        isUnlocked: false,
        createdAt: now,
        updatedAt: now,
      ),
      AchievementModel(
        id: 'ach_5',
        title: 'Daily Player',
        description: 'Play 7 days in a row',
        targetValue: 7,
        currentValue: 0,
        rewardGems: 30,
        isUnlocked: false,
        createdAt: now,
        updatedAt: now,
      ),
    ];
  }

  Future<void> _saveAchievements() async {
    final data = _achievements.map((a) => a.toJson()).toList();
    await _storage.saveAchievements(data);
  }

  Future<void> updateProgress(String achievementId, int progress) async {
    final index = _achievements.indexWhere((a) => a.id == achievementId);
    if (index == -1) return;

    final achievement = _achievements[index];
    if (achievement.isUnlocked) return;

    final newValue = (achievement.currentValue + progress).clamp(0, achievement.targetValue);
    final isNowUnlocked = newValue >= achievement.targetValue;

    _achievements[index] = achievement.copyWith(
      currentValue: newValue,
      isUnlocked: isNowUnlocked,
      updatedAt: DateTime.now(),
    );

    if (isNowUnlocked) {
      await _gameService.addGems(achievement.rewardGems);
    }

    await _saveAchievements();
    notifyListeners();
  }

  Future<void> checkLevelAchievements(int levelsCompleted) async {
    await updateProgress('ach_1', levelsCompleted);
    await updateProgress('ach_4', levelsCompleted);
  }

  Future<void> checkCoinAchievements(int totalCoins) async {
    final achievement = _achievements.firstWhere((a) => a.id == 'ach_2');
    if (!achievement.isUnlocked && totalCoins >= achievement.targetValue) {
      await updateProgress('ach_2', achievement.targetValue);
    }
  }

  Future<void> checkGemAchievements(int totalGems) async {
    final achievement = _achievements.firstWhere((a) => a.id == 'ach_3');
    if (!achievement.isUnlocked && totalGems >= achievement.targetValue) {
      await updateProgress('ach_3', achievement.targetValue);
    }
  }

  Future<void> checkDailyAchievements(int loginStreak) async {
    final achievement = _achievements.firstWhere((a) => a.id == 'ach_5');
    final index = _achievements.indexWhere((a) => a.id == 'ach_5');
    if (index == -1) return;

    _achievements[index] = achievement.copyWith(
      currentValue: loginStreak,
      isUnlocked: loginStreak >= achievement.targetValue,
      updatedAt: DateTime.now(),
    );
    
    if (_achievements[index].isUnlocked && !achievement.isUnlocked) {
      await _gameService.addGems(achievement.rewardGems);
    }

    await _saveAchievements();
    notifyListeners();
  }
}
