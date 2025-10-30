import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  static const String _userKey = 'user_data';
  static const String _achievementsKey = 'achievements_data';
  static const String _dailyRewardsKey = 'daily_rewards_data';
  static const String _dressItemsKey = 'dress_items_data';
  static const String _lastRewardClaimKey = 'last_reward_claim';

  Future<void> saveString(String key, String value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(key, value);
  }

  Future<String?> getString(String key) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(key);
  }

  Future<void> saveUser(Map<String, dynamic> user) async {
    await saveString(_userKey, jsonEncode(user));
  }

  Future<Map<String, dynamic>?> getUser() async {
    final data = await getString(_userKey);
    if (data == null) return null;
    try {
      return jsonDecode(data) as Map<String, dynamic>;
    } catch (e) {
      return null;
    }
  }

  Future<void> saveAchievements(List<Map<String, dynamic>> achievements) async {
    await saveString(_achievementsKey, jsonEncode(achievements));
  }

  Future<List<Map<String, dynamic>>> getAchievements() async {
    final data = await getString(_achievementsKey);
    if (data == null) return [];
    try {
      final list = jsonDecode(data) as List;
      return list.map((e) => e as Map<String, dynamic>).toList();
    } catch (e) {
      return [];
    }
  }

  Future<void> saveDailyRewards(List<Map<String, dynamic>> rewards) async {
    await saveString(_dailyRewardsKey, jsonEncode(rewards));
  }

  Future<List<Map<String, dynamic>>> getDailyRewards() async {
    final data = await getString(_dailyRewardsKey);
    if (data == null) return [];
    try {
      final list = jsonDecode(data) as List;
      return list.map((e) => e as Map<String, dynamic>).toList();
    } catch (e) {
      return [];
    }
  }

  Future<void> saveDressItems(List<Map<String, dynamic>> items) async {
    await saveString(_dressItemsKey, jsonEncode(items));
  }

  Future<List<Map<String, dynamic>>> getDressItems() async {
    final data = await getString(_dressItemsKey);
    if (data == null) return [];
    try {
      final list = jsonDecode(data) as List;
      return list.map((e) => e as Map<String, dynamic>).toList();
    } catch (e) {
      return [];
    }
  }

  Future<void> saveLastRewardClaim(DateTime date) async {
    await saveString(_lastRewardClaimKey, date.toIso8601String());
  }

  Future<DateTime?> getLastRewardClaim() async {
    final data = await getString(_lastRewardClaimKey);
    if (data == null) return null;
    try {
      return DateTime.parse(data);
    } catch (e) {
      return null;
    }
  }

  Future<void> clear() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }
}
