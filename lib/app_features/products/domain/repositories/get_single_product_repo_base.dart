import 'package:dartz/dartz.dart';
import 'package:pharmacy/app_features/products/domain/entities/get_single_product_entity.dart';
import 'package:pharmacy/app_features/products/domain/usecases/get_single_product_usecase.dart';

abstract class GetSingleProductBaseRepository {
  Future<Either<dynamic, GetSingleProductResponseEntity>> call({
    required GetSingleProductParameters parameters,
  });
}
