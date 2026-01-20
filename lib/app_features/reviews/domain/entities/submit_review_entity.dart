class SubmitReviewResponseEntity {
  final bool? success;
  final String? message;
  final ReviewDataEntity? data;

  const SubmitReviewResponseEntity({
    this.success,
    this.message,
    this.data,
  });
}

class ReviewDataEntity {
  final String? id;
  final String? productId;
  final String? userId;
  final int? rating;
  final String? title;
  final String? body;
  final bool? isApproved;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const ReviewDataEntity({
    this.id,
    this.productId,
    this.userId,
    this.rating,
    this.title,
    this.body,
    this.isApproved,
    this.createdAt,
    this.updatedAt,
  });
}
