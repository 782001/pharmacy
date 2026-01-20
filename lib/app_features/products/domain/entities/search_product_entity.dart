class SearchProductResponseEntity {
  final bool? success;
  final String? message;
  final SearchProductsDataEntity? data;

  const SearchProductResponseEntity({
    this.success,
    this.message,
    this.data,
  });
}

class SearchProductsDataEntity {
  final List<SearchProductItemEntity>? products;
  final PaginationEntity? pagination;

  const SearchProductsDataEntity({
    this.products,
    this.pagination,
  });
}

class SearchProductItemEntity {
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

  const SearchProductItemEntity({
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
