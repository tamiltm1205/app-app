class CultureQuest {
  final String id;
  final String title;
  final String description;
  final double progress; // 0.0 to 1.0
  final int bridgePoints;
  final bool isCompleted;

  CultureQuest({
    required this.id,
    required this.title,
    required this.description,
    required this.progress,
    required this.bridgePoints,
    this.isCompleted = false,
  });
}
