import 'package:pharmacy/app_features/products/domain/entities/search_product_entity.dart';

class SearchProductResponseModel extends SearchProductResponseEntity {
  const SearchProductResponseModel({super.success, super.message, super.data});

  factory SearchProductResponseModel.fromJson(Map<String, dynamic> json) {
    return SearchProductResponseModel(
      success: json['success'],
      message: json['message'],
      data: json['data'] != null
          ? SearchProductsDataModel.fromJson(json['data'])
          : null,
    );
  }
}

class SearchProductsDataModel extends SearchProductsDataEntity {
  const SearchProductsDataModel({super.products, super.pagination});

  factory SearchProductsDataModel.fromJson(Map<String, dynamic> json) {
    return SearchProductsDataModel(
      products: (json['products'] as List<dynamic>?)
          ?.map((e) => SearchProductItemModel.fromJson(e))
          .toList(),
      pagination: json['pagination'] != null
          ? PaginationModel.fromJson(json['pagination'])
          : null,
    );
  }
}

class SearchProductItemModel extends SearchProductItemEntity {
  const SearchProductItemModel({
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

  factory SearchProductItemModel.fromJson(Map<String, dynamic> json) {
    return SearchProductItemModel(
      id: json['_id'],
      category: json['category'] != null
          ? ProductCategoryModel.fromJson(json['category'])
          : null,
      name: json['name'],
      slug: json['slug'],
      images: (json['images'] as List<dynamic>?)
          ?.map((e) => e.toString())
          .toList(),
      price: (json['price'] != null) ? (json['price'] as num).toDouble() : null,
      discountPrice: (json['discountPrice'] != null)
          ? (json['discountPrice'] as num).toDouble()
          : null,
      stock: json['stock'],
      shortDescription: json['shortDescription'],
      description: json['description'],
      featured: json['featured'],
      discountTag: json['discountTag'],
      reviewsCount: json['reviewsCount'],
      avgRating: (json['avgRating'] != null)
          ? (json['avgRating'] as num).toDouble()
          : null,
      isActive: json['isActive'],
      isDeleted: json['isDeleted'],
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'])
          : null,
      updatedAt: json['updatedAt'] != null
          ? DateTime.parse(json['updatedAt'])
          : null,
    );
  }
}

class ProductCategoryModel extends ProductCategoryEntity {
  const ProductCategoryModel({super.id, super.name, super.slug});

  factory ProductCategoryModel.fromJson(Map<String, dynamic> json) {
    return ProductCategoryModel(
      id: json['_id'],
      name: json['name'],
      slug: json['slug'],
    );
  }
}

class PaginationModel extends PaginationEntity {
  const PaginationModel({super.page, super.limit, super.total, super.pages});

  factory PaginationModel.fromJson(Map<String, dynamic> json) {
    return PaginationModel(
      page: json['page'],
      limit: json['limit'],
      total: json['total'],
      pages: json['pages'],
    );
  }
}
