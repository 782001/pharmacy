import 'package:pharmacy/app_features/categories/domain/entities/get_all_categories_entity.dart';

class GetAllCategoriesResponseModel extends GetAllCategoriesResponseEntity {
  const GetAllCategoriesResponseModel({
    super.success,
    super.message,
    super.data,
  });

  factory GetAllCategoriesResponseModel.fromJson(Map<String, dynamic> json) {
    return GetAllCategoriesResponseModel(
      success: json['success'],
      message: json['message'],
      data: json['data'] != null
          ? CategoriesDataModel.fromJson(json['data'])
          : null,
    );
  }
}

class CategoriesDataModel extends CategoriesDataEntity {
  const CategoriesDataModel({super.categories});

  factory CategoriesDataModel.fromJson(Map<String, dynamic> json) {
    return CategoriesDataModel(
      categories: (json['categories'] as List<dynamic>?)
          ?.map((e) => CategoryItemModel.fromJson(e))
          .toList(),
    );
  }
}

class CategoryItemModel extends CategoryItemEntity {
  const CategoryItemModel({
    super.id,
    super.name,
    super.slug,
    super.shortDescription,
    super.imageUrl,
    super.isActive,
    super.isDeleted,
    super.createdAt,
    super.updatedAt,
  });

  factory CategoryItemModel.fromJson(Map<String, dynamic> json) {
    return CategoryItemModel(
      id: json['_id'],
      name: json['name'],
      slug: json['slug'],
      shortDescription: json['shortDescription'],
      imageUrl: json['imageUrl'],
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
