class GetCategoryRelatedProductResponseEntity {
  final bool? success;
  final String? message;
  final CategoryRelatedProductsDataEntity? data;

  const GetCategoryRelatedProductResponseEntity({
    this.success,
    this.message,
    this.data,
  });
}

class CategoryRelatedProductsDataEntity {
  final List<CategoryRelatedProductItemEntity>? products;

  const CategoryRelatedProductsDataEntity({
    this.products,
  });
}

class CategoryRelatedProductItemEntity {
  final String? id;
  final ProductCategoryEntity? category;
  final String? name;
  final String? slug;
  final List<String>? images;
  final double? price;
  final double? discountPrice;
  final int? stock;
  final String? shortDescription;
  final String? description;
  final bool? featured;
  final String? discountTag;
  final int? reviewsCount;
  final double? avgRating;
  final bool? isActive;
  final bool? isDeleted;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const CategoryRelatedProductItemEntity({
    this.id,
    this.category,
    this.name,
    this.slug,
    this.images,
    this.price,
    this.discountPrice,
    this.stock,
    this.shortDescription,
    this.description,
    this.featured,
    this.discountTag,
    this.reviewsCount,
    this.avgRating,
    this.isActive,
    this.isDeleted,
    this.createdAt,
    this.updatedAt,
  });
}

class ProductCategoryEntity {
  final String? id;
  final String? name;
  final String? slug;

  const ProductCategoryEntity({
    this.id,
    this.name,
    this.slug,
  });
}
