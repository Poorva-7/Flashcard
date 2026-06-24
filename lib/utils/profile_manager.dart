import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/foundation.dart';

class ProfileManager extends ChangeNotifier {
  static const String _keyName = 'user_name';
  static const String _keyStreak = 'streak';
  static const String _keyScore = 'score';
  static const String _keyLastLogin = 'last_login_date';

  String _userName = 'Student';
  int _streak = 0;
  int _score = 0;

  String get userName => _userName;
  int get streak => _streak;
  int get score => _score;

  ProfileManager() {
    _loadProfile();
    updateStreakIfNeeded();
  }

  Future<void> _loadProfile() async {
    final prefs = await SharedPreferences.getInstance();
    _userName = prefs.getString(_keyName) ?? 'Student';
    _streak = prefs.getInt(_keyStreak) ?? 0;
    _score = prefs.getInt(_keyScore) ?? 0;
    notifyListeners();
  }

  Future<void> updateStreakIfNeeded() async {
    final prefs = await SharedPreferences.getInstance();
    final today = DateTime.now();
    final todayStr =
        '${today.year}-${today.month.toString().padLeft(2, '0')}-${today.day.toString().padLeft(2, '0')}';
    final lastLogin = prefs.getString(_keyLastLogin);

    if (lastLogin == null) {
      await _saveStreak(1, todayStr);
      return;
    }

    final lastDate = DateTime.parse(lastLogin);
    final difference = today.difference(lastDate).inDays;

    if (difference == 1) {
      final currentStreak = (prefs.getInt(_keyStreak) ?? 0) + 1;
      await _saveStreak(currentStreak, todayStr);
    } else if (difference > 1) {
      await _saveStreak(1, todayStr);
    }
  }

  Future<void> _saveStreak(int streakValue, String dateStr) async {
    final prefs = await SharedPreferences.getInstance();
    _streak = streakValue;
    await prefs.setInt(_keyStreak, _streak);
    await prefs.setString(_keyLastLogin, dateStr);
    notifyListeners();
  }

  Future<void> addScore(int points) async {
    final prefs = await SharedPreferences.getInstance();
    _score = (prefs.getInt(_keyScore) ?? 0) + points;
    await prefs.setInt(_keyScore, _score);
    notifyListeners();
  }

  Future<void> updateUserName(String name) async {
    final prefs = await SharedPreferences.getInstance();
    _userName = name.trim();
    await prefs.setString(_keyName, _userName);
    notifyListeners();
  }
}

final ProfileManager profileManager = ProfileManager();
