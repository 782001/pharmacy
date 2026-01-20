import 'package:dartz/dartz.dart';
import 'package:dartz/dartz.dart';
import 'package:pharmacy/app_features/products/domain/entities/search_product_entity.dart';
import 'package:pharmacy/app_features/products/domain/usecases/search_product_usecase.dart';

abstract class SearchProductBaseRepository {
  Future<Either<dynamic, SearchProductResponseEntity>> call({
    required SearchProductParameters parameters,
  });
}

