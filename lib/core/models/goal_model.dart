class Goal {
  final String id;
  final String title;
  final String category;
  final String level;
  final List<Phase> phases;
  final DateTime createdAt;

  Goal({
    required this.id,
    required this.title,
    required this.category,
    required this.level,
    required this.phases,
    required this.createdAt,
  });
}

class Phase {
  final String id;
  final int phaseNumber;
  final String title;
  final String description;
  final List<String> milestones;
  final int estimatedDays;
  final bool completed;

  Phase({
    required this.id,
    required this.phaseNumber,
    required this.title,
    required this.description,
    required this.milestones,
    required this.estimatedDays,
    this.completed = false,
  });
}
