class DailyRoutine {
  final RoutineSlot morning;
  final RoutineSlot afternoon;
  final RoutineSlot evening;

  DailyRoutine({required this.morning, required this.afternoon, required this.evening});

  factory DailyRoutine.fromJson(Map<String, dynamic> json) {
    return DailyRoutine(
      morning: RoutineSlot.fromJson(json['morning']),
      afternoon: RoutineSlot.fromJson(json['afternoon']),
      evening: RoutineSlot.fromJson(json['evening']),
    );
  }
}

class RoutineSlot {
  final String type;
  final String title;
  final String description;

  RoutineSlot({required this.type, required this.title, required this.description});

  factory RoutineSlot.fromJson(Map<String, dynamic> json) {
    return RoutineSlot(
      type: json['type'],
      title: json['title'],
      description: json['description'],
    );
  }
}