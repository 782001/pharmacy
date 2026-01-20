import 'package:dartz/dartz.dart';
import 'package:pharmacy/app_features/products/domain/entities/get_featured_product_entity.dart';
import 'package:pharmacy/app_features/products/domain/usecases/get_featured_product_usecase.dart';

abstract class GetFeaturedProductBaseRepository {
  Future<Either<dynamic, GetFeaturedProductResponseEntity>> call({
    required GetFeaturedProductParameters parameters,
  });
}
