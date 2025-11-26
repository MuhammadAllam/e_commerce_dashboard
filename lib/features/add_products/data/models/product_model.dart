import 'dart:io';

import '../../domain/entities/product_entity.dart';
import 'review_model.dart';

class ProductModel {
  final String name;
  final String code;
  final String description;
  String? imageUrl;
  final File image;
  final double price;
  final bool isOrganic;
  final bool isFeatured;
  final int expirationMonths;
  final int numberOfCalories;
  final int caloriesUnitAmount;
  final int ratingCount;
  final int sellingCount;
  final List<ReviewModel> reviews;

  ProductModel({
    required this.expirationMonths,
    required this.isOrganic,
    required this.numberOfCalories,
    required this.caloriesUnitAmount,
    required this.ratingCount,
    required this.name,
    required this.code,
    required this.description,
    required this.price,
    required this.image,
    required this.isFeatured,
    required this.reviews,
    this.sellingCount = 0,
    this.imageUrl,
  });

  factory ProductModel.fromEntity(ProductEntity product) {
    return ProductModel(
      name: product.name,
      code: product.code,
      description: product.description,
      price: product.price,
      image: product.image,
      isFeatured: product.isFeatured,
      imageUrl: product.imageUrl,
      expirationMonths: product.expirationMonths,
      isOrganic: product.isOrganic,
      numberOfCalories: product.numberOfCalories,
      caloriesUnitAmount: product.caloriesUnitAmount,
      ratingCount: product.ratingCount,
      reviews: product.reviews.map((e) => ReviewModel.fromEntity(e)).toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'code': code,
      'description': description,
      'price': price,
      'isFeatured': isFeatured,
      'imageUrl': imageUrl,
      'expirationMonths': expirationMonths,
      'isOrganic': isOrganic,
      'numberOfCalories': numberOfCalories,
      'caloriesUnitAmount': caloriesUnitAmount,
      'ratingCount': ratingCount,
      'sellingCount': sellingCount,
      'reviews': reviews.map((e) => e.toJson()).toList(),
    };
  }
}
