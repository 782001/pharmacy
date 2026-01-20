import 'package:dartz/dartz.dart';
import 'package:pharmacy/app_features/cart/domain/entities/get_cart_items_entity.dart';
import 'package:pharmacy/core/base_usecase/base_usecase.dart';
import 'package:dartz/dartz.dart';

abstract class GetCartItemsBaseRepository {
  Future<Either<dynamic, GetCartItemsResponseEntity>> call({
    required NoParemeters parameters,
  });
}

