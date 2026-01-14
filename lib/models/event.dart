class CulturalEvent {
  final String id;
  final String title;
  final String hostName;
  final DateTime dateTime;
  final double price;
  final List<String> tags;
  final String imageUrl;
  final String category;

  CulturalEvent({
    required this.id,
    required this.title,
    required this.hostName,
    required this.dateTime,
    required this.price,
    required this.tags,
    required this.imageUrl,
    required this.category,
  });
}
