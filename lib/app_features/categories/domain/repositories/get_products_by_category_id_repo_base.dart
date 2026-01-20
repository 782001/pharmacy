import 'package:dartz/dartz.dart';
import 'package:dartz/dartz.dart';
import 'package:pharmacy/app_features/categories/domain/entities/get_products_by_category_id_entity.dart';
import 'package:pharmacy/app_features/categories/domain/usecases/get_products_by_category_id_usecase.dart';

abstract class GetProductsByCategoryIdBaseRepository {
  Future<Either<dynamic, GetProductsByCategoryResponseEntity>> call({
    required GetProductsByCategoryIdParameters parameters,
  });
}

