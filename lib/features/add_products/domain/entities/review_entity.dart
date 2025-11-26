class ReviewEntity {
  final String name;
  final String image;
  final double rating;
  final String comment;
  final DateTime createdAt;

  ReviewEntity({
    required this.name,
    required this.image,
    required this.rating,
    required this.comment,
    required this.createdAt,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'image': image,
      'rating': rating,
      'comment': comment,
      'createdAt': createdAt.toIso8601String(),
    };
  }
}
