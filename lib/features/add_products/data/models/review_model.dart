import '../../domain/entities/review_entity.dart';

class ReviewModel {
  final String name;
  final String image;
  final double rating;
  final String comment;
  final DateTime createdAt;

  ReviewModel({
    required this.name,
    required this.image,
    required this.rating,
    required this.comment,
    required this.createdAt,
  });

  factory ReviewModel.fromEntity(ReviewEntity product) {
    return ReviewModel(
      name: product.name,
      image: product.image,
      rating: product.rating,
      comment: product.comment,
      createdAt: product.createdAt,
    );
  }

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
