import 'package:pharmacy/app_features/categories/domain/entities/get_products_by_category_id_entity.dart';

class GetProductsByCategoryResponseModel extends GetProductsByCategoryResponseEntity {
  const GetProductsByCategoryResponseModel({
    super.success,
    super.message,
    super.data,
  });

  factory GetProductsByCategoryResponseModel.fromJson(Map<String, dynamic> json) {
    return GetProductsByCategoryResponseModel(
      success: json['success'],
      message: json['message'],
      data: json['data'] != null
          ? ProductsByCategoryDataModel.fromJson(json['data'])
          : null,
    );
  }
}

class ProductsByCategoryDataModel extends ProductsByCategoryDataEntity {
  const ProductsByCategoryDataModel({
    super.products,
    super.pagination,
  });

  factory ProductsByCategoryDataModel.fromJson(Map<String, dynamic> json) {
    return ProductsByCategoryDataModel(
      products: (json['products'] as List<dynamic>?)
          ?.map((e) => ProductItemModel.fromJson(e))
          .toList(),
      pagination: json['pagination'] != null
          ? PaginationModel.fromJson(json['pagination'])
          : null,
    );
  }
}

class ProductItemModel extends ProductItemEntity {
  const ProductItemModel({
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

  factory ProductItemModel.fromJson(Map<String, dynamic> json) {
    return ProductItemModel(
      id: json['_id'],
      category: json['category'] != null
          ? CategoryItemModel.fromJson(json['category'])
          : null,
      name: json['name'],
      slug: json['slug'],
      images: (json['images'] as List<dynamic>?)?.map((e) => e.toString()).toList(),
      price: (json['price'] as num?)?.toDouble(),
      discountPrice: (json['discountPrice'] as num?)?.toDouble(),
      stock: json['stock'],
      shortDescription: json['shortDescription'],
      description: json['description'],
      featured: json['featured'],
      discountTag: json['discountTag'],
      reviewsCount: json['reviewsCount'],
      avgRating: (json['avgRating'] as num?)?.toDouble(),
      isActive: json['isActive'],
      isDeleted: json['isDeleted'],
      createdAt: json['createdAt'] != null ? DateTime.parse(json['createdAt']) : null,
      updatedAt: json['updatedAt'] != null ? DateTime.parse(json['updatedAt']) : null,
    );
  }
}

class CategoryItemModel extends CategoryItemEntity {
  const CategoryItemModel({
    super.id,
    super.name,
    super.slug,
  });

  factory CategoryItemModel.fromJson(Map<String, dynamic> json) {
    return CategoryItemModel(
      id: json['_id'],
      name: json['name'],
      slug: json['slug'],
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
