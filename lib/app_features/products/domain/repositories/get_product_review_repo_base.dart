import 'package:dartz/dartz.dart';
import 'package:pharmacy/app_features/products/domain/entities/get_product_review_entity.dart';
import 'package:pharmacy/app_features/products/domain/usecases/get_product_review_usecase.dart';

abstract class GetProductReviewBaseRepository {
  Future<Either<dynamic, GetProductReviewResponseEntity>> call({
    required GetProductReviewParameters parameters,
  });
}
