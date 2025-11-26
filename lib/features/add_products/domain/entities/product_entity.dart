import 'dart:io';

import 'review_entity.dart';

class ProductEntity {
  final String name;
  final String code;
  final String description;
  final double price;
  final bool isFeatured;
  final File image;
  String? imageUrl;
  final int expirationMonths;
  final bool isOrganic;
  final int numberOfCalories;
  final int caloriesUnitAmount;
  final int ratingCount;
  final List<ReviewEntity> reviews;

  ProductEntity({
    required this.expirationMonths,
    required this.isOrganic,
    required this.numberOfCalories,
    required this.caloriesUnitAmount,
    required this.ratingCount,
    required this.name,
    required this.code,
    required this.description,
    required this.price,
    required this.isFeatured,
    required this.image,
    this.imageUrl,
    required this.reviews,
  });
}
