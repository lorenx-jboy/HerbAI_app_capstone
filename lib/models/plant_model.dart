class Plant {
  final String id;
  final String name;
  final String scientificName;
  final String description;
  final double rating;
  final int reviewCount;
  final List<String> medicinalUses;
  final List<String> preparationMethods;
  final List<String> safetyWarnings;
  final String ethnobotanicalInfo;
  final String imageUrl;
  final List<String> categories;

  Plant({
    required this.id,
    required this.name,
    required this.scientificName,
    required this.description,
    required this.rating,
    required this.reviewCount,
    required this.medicinalUses,
    required this.preparationMethods,
    required this.safetyWarnings,
    required this.ethnobotanicalInfo,
    required this.imageUrl,
    required this.categories,
  });
}

class Review {
  final String id;
  final String userName;
  final String userAvatar;
  final double rating;
  final String comment;
  final DateTime date;

  Review({
    required this.id,
    required this.userName,
    required this.userAvatar,
    required this.rating,
    required this.comment,
    required this.date,
  });
}
