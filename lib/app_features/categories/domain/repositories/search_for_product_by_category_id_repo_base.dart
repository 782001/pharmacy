import 'package:dartz/dartz.dart';
import 'package:dartz/dartz.dart';
import 'package:pharmacy/app_features/categories/domain/entities/search_for_product_by_category_id_entity.dart';
import 'package:pharmacy/app_features/categories/domain/usecases/search_for_product_by_category_id_usecase.dart';

abstract class SearchForProductByCategoryIdBaseRepository {
  Future<Either<dynamic, SearchForProductByCategoryIdResponseEntity>> call({
    required SearchForProductByCategoryIdParameters parameters,
  });
}

