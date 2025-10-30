import 'package:flutter/foundation.dart';
import 'package:sparkleforge/models/daily_reward_model.dart';
import 'package:sparkleforge/services/storage_service.dart';
import 'package:sparkleforge/services/game_service.dart';

class RewardService extends ChangeNotifier {
  final StorageService _storage = StorageService();
  final GameService _gameService;
  List<DailyRewardModel> _dailyRewards = [];
  DateTime? _lastClaimDate;
  int _offlineMinutes = 0;

  RewardService(this._gameService);

  List<DailyRewardModel> get dailyRewards => _dailyRewards;
  int get currentDay => _dailyRewards.where((r) => r.isClaimed).length + 1;
  bool get canClaimDaily => _canClaimToday();
  int get offlineMinutes => _offlineMinutes;

  Future<void> initialize() async {
    await _loadDailyRewards();
    _lastClaimDate = await _storage.getLastRewardClaim();
    _calculateOfflineTime();
    notifyListeners();
  }

  Future<void> _loadDailyRewards() async {
    final data = await _storage.getDailyRewards();
    if (data.isNotEmpty) {
      try {
        _dailyRewards = data.map((e) => DailyRewardModel.fromJson(e)).toList();
        return;
      } catch (e) {
        // Continue to create defaults
      }
    }
    _createDefaultRewards();
  }

  void _createDefaultRewards() {
    _dailyRewards = [
      DailyRewardModel(day: 1, coins: 100, gems: 0, isClaimed: false),
      DailyRewardModel(day: 2, coins: 200, gems: 0, isClaimed: false),
      DailyRewardModel(day: 3, coins: 300, gems: 5, isClaimed: false),
      DailyRewardModel(day: 4, coins: 400, gems: 0, isClaimed: false),
      DailyRewardModel(day: 5, coins: 500, gems: 10, isClaimed: false),
      DailyRewardModel(day: 6, coins: 600, gems: 0, isClaimed: false),
      DailyRewardModel(day: 7, coins: 1000, gems: 20, isClaimed: false),
    ];
  }

  Future<void> _saveRewards() async {
    final data = _dailyRewards.map((r) => r.toJson()).toList();
    await _storage.saveDailyRewards(data);
  }

  bool _canClaimToday() {
    if (_lastClaimDate == null) return true;
    final now = DateTime.now();
    final lastClaim = _lastClaimDate!;
    return now.year != lastClaim.year || 
           now.month != lastClaim.month || 
           now.day != lastClaim.day;
  }

  Future<DailyRewardModel?> claimDailyReward() async {
    if (!_canClaimToday()) return null;
    final index = _dailyRewards.indexWhere((r) => !r.isClaimed);
    if (index == -1) {
      _resetDailyRewards();
      return await claimDailyReward();
    }

    final reward = _dailyRewards[index];
    _dailyRewards[index] = reward.copyWith(isClaimed: true);
    
    await _gameService.addCoins(reward.coins);
    if (reward.gems > 0) {
      await _gameService.addGems(reward.gems);
    }

    _lastClaimDate = DateTime.now();
    await _storage.saveLastRewardClaim(_lastClaimDate!);
    await _saveRewards();
    notifyListeners();
    return reward;
  }

  void _resetDailyRewards() {
    for (int i = 0; i < _dailyRewards.length; i++) {
      _dailyRewards[i] = _dailyRewards[i].copyWith(isClaimed: false);
    }
  }

  void _calculateOfflineTime() {
    if (_lastClaimDate == null) {
      _offlineMinutes = 0;
      return;
    }
    final diff = DateTime.now().difference(_lastClaimDate!);
    _offlineMinutes = (diff.inMinutes).clamp(0, 120);
  }

  Future<Map<String, int>> claimOfflineReward() async {
    if (_offlineMinutes == 0) return {'coins': 0, 'gems': 0};
    final coinsEarned = (_offlineMinutes * 2).clamp(0, 200);
    final gemsEarned = (_offlineMinutes ~/ 30).clamp(0, 4);
    
    await _gameService.addCoins(coinsEarned);
    if (gemsEarned > 0) {
      await _gameService.addGems(gemsEarned);
    }
    
    _offlineMinutes = 0;
    notifyListeners();
    return {'coins': coinsEarned, 'gems': gemsEarned};
  }

  Future<Map<String, int>> claimBonusReward() async {
    const coins = 150;
    const gems = 3;
    await _gameService.addCoins(coins);
    await _gameService.addGems(gems);
    notifyListeners();
    return {'coins': coins, 'gems': gems};
  }
}
