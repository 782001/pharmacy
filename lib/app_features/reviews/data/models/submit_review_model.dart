import 'package:pharmacy/app_features/reviews/domain/entities/submit_review_entity.dart';

class SubmitReviewResponseModel extends SubmitReviewResponseEntity {
  const SubmitReviewResponseModel({super.success, super.message, super.data});

  factory SubmitReviewResponseModel.fromJson(Map<String, dynamic> json) {
    return SubmitReviewResponseModel(
      success: json['success'],
      message: json['message'],
      data: json['data'] != null
          ? ReviewDataModel.fromJson(json['data'])
          : null,
    );
  }
}

class ReviewDataModel extends ReviewDataEntity {
  const ReviewDataModel({
    super.id,
    super.productId,
    super.userId,
    super.rating,
    super.title,
    super.body,
    super.isApproved,
    super.createdAt,
    super.updatedAt,
  });

  factory ReviewDataModel.fromJson(Map<String, dynamic> json) {
    return ReviewDataModel(
      id: json['_id'],
      productId: json['product'],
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
