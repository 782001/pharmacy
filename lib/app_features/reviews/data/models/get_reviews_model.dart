import 'package:pharmacy/app_features/cart/data/models/add_to_cart_model.dart';
import 'package:pharmacy/app_features/reviews/domain/entities/get_reviews_entity.dart';

class GetReviewsResponseModel extends GetReviewsResponseEntity {
  const GetReviewsResponseModel({super.success, super.message, super.data});

  factory GetReviewsResponseModel.fromJson(Map<String, dynamic> json) {
    return GetReviewsResponseModel(
      success: json['success'],
      message: json['message'],
      data: json['data'] != null
          ? ReviewsDataModel.fromJson(json['data'])
          : null,
    );
  }
}

class ReviewsDataModel extends ReviewsDataEntity {
  const ReviewsDataModel({super.reviews});

  factory ReviewsDataModel.fromJson(Map<String, dynamic> json) {
    return ReviewsDataModel(
      reviews: (json['reviews'] as List<dynamic>?)
          ?.map((e) => ReviewItemModel.fromJson(e))
          .toList(),
    );
  }
}

class ReviewItemModel extends ReviewItemEntity {
  const ReviewItemModel({
    super.id,
    super.product,
    super.userId,
    super.rating,
    super.title,
    super.body,
    super.isApproved,
    super.createdAt,
    super.updatedAt,
  });

  factory ReviewItemModel.fromJson(Map<String, dynamic> json) {
    return ReviewItemModel(
      id: json['_id'],
      product: json['product'] != null
          ? ProductModel.fromJson(json['product'])
          : null,
      userId: json['user'],
      rating: json['rating'],
      title: json['title'],
      body: json['body'],
      isApproved: json['isApproved'],
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'])
          : null,
      updatedAt: json['updatedAt'] != null
          ? DateTime.parse(json['updatedAt'])
          : null,
    );
  }
}
