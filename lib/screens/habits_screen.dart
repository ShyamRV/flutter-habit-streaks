import 'package:flutter/material.dart';

import '../services/habit_store.dart';

class HabitsScreen extends StatefulWidget {
  const HabitsScreen({super.key, required this.store});

  final HabitStore store;

  @override
  State<HabitsScreen> createState() => _HabitsScreenState();
}

class _HabitsScreenState extends State<HabitsScreen> {
  @override
  void initState() {
    super.initState();
    widget.store.load();
  }

  Future<void> _addHabit() async {
    final controller = TextEditingController();
    final name = await showDialog<String>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('New habit'),
          content: TextField(
            controller: controller,
            autofocus: true,
            decoration: const InputDecoration(hintText: 'e.g. Read 20 minutes'),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
            FilledButton(
              onPressed: () => Navigator.pop(context, controller.text.trim()),
              child: const Text('Add'),
            ),
          ],
        );
      },
    );
    controller.dispose();
    if (name != null && name.isNotEmpty) await widget.store.add(name);
  }

  List<DateTime> get _week {
    final today = DateTime.now();
    final start = today.subtract(Duration(days: today.weekday - 1));
    return [for (var i = 0; i < 7; i++) start.add(Duration(days: i))];
  }

  @override
  Widget build(BuildContext context) {
    const labels = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];
    return ListenableBuilder(
      listenable: widget.store,
      builder: (context, _) {
        final habits = widget.store.habits;
        return Scaffold(
          appBar: AppBar(title: const Text('Habit Streaks')),
          body: habits.isEmpty
              ? const Center(child: Text('Add a habit to start a streak.'))
              : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: habits.length,
                  itemBuilder: (context, index) {
                    final habit = habits[index];
                    final todayDone = habit.doneOn(DateTime.now());
                    return Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    habit.name,
                                    style: Theme.of(context).textTheme.titleMedium,
                                  ),
                                ),
                                Text('${habit.streak} day streak'),
                                IconButton(
                                  icon: const Icon(Icons.delete_outline),
                                  onPressed: () => widget.store.remove(habit.id),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                for (var i = 0; i < 7; i++)
                                  Column(
                                    children: [
                                      Text(labels[i], style: Theme.of(context).textTheme.labelSmall),
                                      const SizedBox(height: 4),
                                      CircleAvatar(
                                        radius: 14,
                                        backgroundColor: habit.doneOn(_week[i])
                                            ? Theme.of(context).colorScheme.primary
                                            : Theme.of(context).colorScheme.surfaceContainerHighest,
                                        child: habit.doneOn(_week[i])
                                            ? const Icon(Icons.check, size: 14, color: Colors.white)
                                            : null,
                                      ),
                                    ],
                                  ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            FilledButton.tonal(
                              onPressed: () => widget.store.toggleToday(habit),
                              child: Text(todayDone ? 'Undo today' : 'Mark today done'),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
          floatingActionButton: FloatingActionButton(
            onPressed: _addHabit,
            child: const Icon(Icons.add),
          ),
        );
      },
    );
  }
}
