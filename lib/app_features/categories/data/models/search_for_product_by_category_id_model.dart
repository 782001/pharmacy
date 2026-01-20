import 'package:pharmacy/app_features/categories/data/models/get_products_by_category_id_model.dart';
import 'package:pharmacy/app_features/categories/domain/entities/search_for_product_by_category_id_entity.dart';


class SearchForProductByCategoryIdResponseModel extends SearchForProductByCategoryIdResponseEntity {
  const SearchForProductByCategoryIdResponseModel({
    super.success,
    super.message,
    super.data,
  });

  factory SearchForProductByCategoryIdResponseModel.fromJson(Map<String, dynamic> json) {
    return SearchForProductByCategoryIdResponseModel(
      success: json['success'],
      message: json['message'],
      data: json['data'] != null
          ? ProductsByCategoryDataModel.fromJson(json['data']) // reuse model
          : null,
    );
  }
}
