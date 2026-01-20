class GetAllCategoriesResponseEntity {
  final bool? success;
  final String? message;
  final CategoriesDataEntity? data;

  const GetAllCategoriesResponseEntity({
    this.success,
    this.message,
    this.data,
  });
}

class CategoriesDataEntity {
  final List<CategoryItemEntity>? categories;

  const CategoriesDataEntity({
    this.categories,
  });
}

class CategoryItemEntity {
  final String? id;
  final String? name;
  final String? slug;
  final String? shortDescription;
  final String? imageUrl;
  final bool? isActive;
  final bool? isDeleted;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const CategoryItemEntity({
    this.id,
    this.name,
    this.slug,
    this.shortDescription,
    this.imageUrl,
    this.isActive,
    this.isDeleted,
    this.createdAt,
    this.updatedAt,
  });
}
