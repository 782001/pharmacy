import 'package:dartz/dartz.dart';
import 'package:dartz/dartz.dart';
import 'package:pharmacy/app_features/products/domain/entities/get_category_related_product_entity.dart';
import 'package:pharmacy/app_features/products/domain/usecases/get_category_related_product_usecase.dart';

abstract class GetCategoryRelatedProductBaseRepository {
  Future<Either<dynamic, GetCategoryRelatedProductResponseEntity>> call({
    required GetCategoryRelatedProductParameters parameters,
  });
}

