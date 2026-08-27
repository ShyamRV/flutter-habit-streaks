import 'package:flutter/material.dart';

import 'screens/habits_screen.dart';
import 'services/habit_store.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final _store = HabitStore();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Habit Streaks',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: HabitsScreen(store: _store),
    );
  }
}
