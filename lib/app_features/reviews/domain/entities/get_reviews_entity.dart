import 'package:pharmacy/app_features/cart/domain/entities/cart_entity.dart';

class GetReviewsResponseEntity {
  final bool? success;
  final String? message;
  final ReviewsDataEntity? data;

  const GetReviewsResponseEntity({
    this.success,
    this.message,
    this.data,
  });
}

class ReviewsDataEntity {
  final List<ReviewItemEntity>? reviews;

  const ReviewsDataEntity({
    this.reviews,
  });
}

class ReviewItemEntity {
  final String? id;
  final ProductEntity? product;
  final String? userId;
  final int? rating;
  final String? title;
  final String? body;
  final bool? isApproved;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const ReviewItemEntity({
    this.id,
    this.product,
    this.userId,
    this.rating,
    this.title,
    this.body,
    this.isApproved,
    this.createdAt,
    this.updatedAt,
  });
}
