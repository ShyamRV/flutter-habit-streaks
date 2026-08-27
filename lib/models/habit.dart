class Habit {
  Habit({
    required this.id,
    required this.name,
    required this.completedDays,
  });

  final String id;
  final String name;
  final Set<String> completedDays;

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'completedDays': completedDays.toList(),
      };

  factory Habit.fromJson(Map<String, dynamic> json) {
    return Habit(
      id: json['id'] as String,
      name: json['name'] as String,
      completedDays: {
        for (final day in json['completedDays'] as List<dynamic>) day as String,
      },
    );
  }

  static String dateKey(DateTime date) =>
      '${date.year.toString().padLeft(4, '0')}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';

  bool doneOn(DateTime date) => completedDays.contains(dateKey(date));

  int get streak {
    var cursor = DateTime.now();
    if (!doneOn(cursor)) {
      cursor = cursor.subtract(const Duration(days: 1));
    }
    var count = 0;
    while (doneOn(cursor)) {
      count++;
      cursor = cursor.subtract(const Duration(days: 1));
    }
    return count;
  }
}
