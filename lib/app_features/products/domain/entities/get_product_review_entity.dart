class GetProductReviewResponseEntity {
  final bool? success;
  final String? message;
  final ProductReviewDataEntity? data;

  const GetProductReviewResponseEntity({
    this.success,
    this.message,
    this.data,
  });
}

class ProductReviewDataEntity {
  final List<ProductReviewItemEntity>? reviews;
  final PaginationEntity? pagination;

  const ProductReviewDataEntity({
    this.reviews,
    this.pagination,
  });
}

class ProductReviewItemEntity {
  final String? id;
  final String? productId;
  final String? userId;
  final int? rating;
  final String? title;
  final String? body;
  final bool? isApproved;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const ProductReviewItemEntity({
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

class PaginationEntity {
  final int? page;
  final int? limit;
  final int? total;
  final int? pages;

  const PaginationEntity({
    this.page,
    this.limit,
    this.total,
    this.pages,
  });
}
