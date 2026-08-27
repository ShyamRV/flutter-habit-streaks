import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/habit.dart';

class HabitStore extends ChangeNotifier {
  static const _key = 'habits_v1';
  final List<Habit> _habits = [];

  List<Habit> get habits => List.unmodifiable(_habits);

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_key);
    _habits
      ..clear()
      ..addAll(
        raw == null
            ? []
            : (jsonDecode(raw) as List<dynamic>)
                .map((item) => Habit.fromJson(item as Map<String, dynamic>)),
      );
    notifyListeners();
  }

  Future<void> _persist() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, jsonEncode(_habits.map((h) => h.toJson()).toList()));
  }

  Future<void> add(String name) async {
    _habits.add(
      Habit(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        name: name,
        completedDays: {},
      ),
    );
    notifyListeners();
    await _persist();
  }

  Future<void> toggleToday(Habit habit) async {
    final key = Habit.dateKey(DateTime.now());
    if (habit.completedDays.contains(key)) {
      habit.completedDays.remove(key);
    } else {
      habit.completedDays.add(key);
    }
    notifyListeners();
    await _persist();
  }

  Future<void> remove(String id) async {
    _habits.removeWhere((habit) => habit.id == id);
    notifyListeners();
    await _persist();
  }
}
