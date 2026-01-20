import 'package:dartz/dartz.dart';
import 'package:pharmacy/app_features/cart/domain/entities/add_to_cart_entity.dart';
import 'package:pharmacy/app_features/cart/domain/usecases/add_to_cart_usecase.dart';
import 'package:dartz/dartz.dart';

abstract class AddToCartBaseRepository {
  Future<Either<dynamic, AddToCartResponseEntity>> call({
    required AddToCartParameters parameters,
  });
}

