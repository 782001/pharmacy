import 'package:dartz/dartz.dart';
import 'package:dartz/dartz.dart';
import 'package:pharmacy/app_features/categories/domain/entities/get_all_categories_entity.dart';
import 'package:pharmacy/app_features/categories/domain/usecases/get_all_categories_usecase.dart';

abstract class GetAllCategoriesBaseRepository {
  Future<Either<dynamic, GetAllCategoriesResponseEntity>> call({
    required GetAllCategoriesParameters parameters,
  });
}

