class Stay {
  final String id;
  final String title;
  final String location;
  final double pricePerNight;
  final double rating;
  final String imageUrl;
  final String hostName;
  final String hostImageUrl;
  final List<String> cultureBadges;
  final String description;
  final List<CulturePackItem> culturePack;
  final List<String> features;

  Stay({
    required this.id,
    required this.title,
    required this.location,
    required this.pricePerNight,
    required this.rating,
    required this.imageUrl,
    required this.hostName,
    required this.hostImageUrl,
    required this.cultureBadges,
    required this.description,
    required this.culturePack,
    required this.features,
  });
}

class CulturePackItem {
  final String title;
  final String imageUrl;
  final String description;

  CulturePackItem({
    required this.title,
    required this.imageUrl,
    required this.description,
  });
}
