
import 'package:pharmacy/app_features/products/domain/entities/get_product_review_entity.dart';

class GetProductReviewResponseModel extends GetProductReviewResponseEntity {
  const GetProductReviewResponseModel({
    super.success,
    super.message,
    super.data,
  });

  factory GetProductReviewResponseModel.fromJson(Map<String, dynamic> json) {
    return GetProductReviewResponseModel(
      success: json['success'],
      message: json['message'],
      data: json['data'] != null
          ? ProductReviewDataModel.fromJson(json['data'])
          : null,
    );
  }
}

class ProductReviewDataModel extends ProductReviewDataEntity {
  const ProductReviewDataModel({
    super.reviews,
    super.pagination,
  });

  factory ProductReviewDataModel.fromJson(Map<String, dynamic> json) {
    return ProductReviewDataModel(
      reviews: (json['reviews'] as List<dynamic>?)
          ?.map((e) => ProductReviewItemModel.fromJson(e))
          .toList(),
      pagination: json['pagination'] != null
          ? PaginationModel.fromJson(json['pagination'])
          : null,
    );
  }
}

class ProductReviewItemModel extends ProductReviewItemEntity {
  const ProductReviewItemModel({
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

  factory ProductReviewItemModel.fromJson(Map<String, dynamic> json) {
    return ProductReviewItemModel(
      id: json['_id'],
      productId: json['product'],
      userId: json['user'],
      rating: json['rating'],
      title: json['title'],
      body: json['body'],
      isApproved: json['isApproved'],
      createdAt: json['createdAt'] != null ? DateTime.parse(json['createdAt']) : null,
      updatedAt: json['updatedAt'] != null ? DateTime.parse(json['updatedAt']) : null,
    );
  }
}

class PaginationModel extends PaginationEntity {
  const PaginationModel({
    super.page,
    super.limit,
    super.total,
    super.pages,
  });

  factory PaginationModel.fromJson(Map<String, dynamic> json) {
    return PaginationModel(
      page: json['page'],
      limit: json['limit'],
      total: json['total'],
      pages: json['pages'],
    );
  }
}
