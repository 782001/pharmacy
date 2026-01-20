import 'package:pharmacy/app_features/categories/domain/entities/get_products_by_category_id_entity.dart';


class SearchForProductByCategoryIdResponseEntity {
  final bool? success;
  final String? message;
  final ProductsByCategoryDataEntity? data; 

  const SearchForProductByCategoryIdResponseEntity({
    this.success,
    this.message,
    this.data,
  });
}
