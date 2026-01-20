import 'package:pharmacy/app_features/products/domain/entities/get_featured_product_entity.dart';

class GetFeaturedProductResponseModel extends GetFeaturedProductResponseEntity {
  const GetFeaturedProductResponseModel({
    super.success,
    super.message,
    super.data,
  });

  factory GetFeaturedProductResponseModel.fromJson(Map<String, dynamic> json) {
    return GetFeaturedProductResponseModel(
      success: json['success'],
      message: json['message'],
      data: json['data'] != null
          ? FeaturedProductsDataModel.fromJson(json['data'])
          : null,
    );
  }
}

class FeaturedProductsDataModel extends FeaturedProductsDataEntity {
  const FeaturedProductsDataModel({
    super.products,
  });

  factory FeaturedProductsDataModel.fromJson(Map<String, dynamic> json) {
    return FeaturedProductsDataModel(
      products: (json['products'] as List<dynamic>?)
          ?.map((e) => FeaturedProductItemModel.fromJson(e))
          .toList(),
    );
  }
}

class FeaturedProductItemModel extends FeaturedProductItemEntity {
  const FeaturedProductItemModel({
    super.id,
    super.category,
    super.name,
    super.slug,
    super.images,
    super.price,
    super.discountPrice,
    super.stock,
    super.shortDescription,
    super.description,
    super.featured,
    super.discountTag,
    super.reviewsCount,
    super.avgRating,
    super.isActive,
    super.isDeleted,
    super.createdAt,
    super.updatedAt,
  });

  factory FeaturedProductItemModel.fromJson(Map<String, dynamic> json) {
    return FeaturedProductItemModel(
      id: json['_id'],
      category: json['category'] != null
          ? ProductCategoryModel.fromJson(json['category'])
          : null,
      name: json['name'],
      slug: json['slug'],
      images: (json['images'] as List<dynamic>?)?.map((e) => e.toString()).toList(),
      price: (json['price'] != null) ? (json['price'] as num).toDouble() : null,
      discountPrice: (json['discountPrice'] != null) ? (json['discountPrice'] as num).toDouble() : null,
      stock: json['stock'],
      shortDescription: json['shortDescription'],
      description: json['description'],
      featured: json['featured'],
      discountTag: json['discountTag'],
      reviewsCount: json['reviewsCount'],
      avgRating: (json['avgRating'] != null) ? (json['avgRating'] as num).toDouble() : null,
      isActive: json['isActive'],
      isDeleted: json['isDeleted'],
      createdAt: json['createdAt'] != null ? DateTime.parse(json['createdAt']) : null,
      updatedAt: json['updatedAt'] != null ? DateTime.parse(json['updatedAt']) : null,
    );
  }
}

class ProductCategoryModel extends ProductCategoryEntity {
  const ProductCategoryModel({
    super.id,
    super.name,
    super.slug,
  });

  factory ProductCategoryModel.fromJson(Map<String, dynamic> json) {
    return ProductCategoryModel(
      id: json['_id'],
      name: json['name'],
      slug: json['slug'],
    );
  }
}
