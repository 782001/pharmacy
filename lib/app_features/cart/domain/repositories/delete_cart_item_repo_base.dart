import 'package:dartz/dartz.dart';
import 'package:pharmacy/app_features/cart/domain/entities/delete_cart_item_entity.dart';
import 'package:pharmacy/app_features/cart/domain/usecases/delete_cart_item_usecase.dart';

abstract class DeleteCartItemBaseRepository {
  Future<Either<dynamic, DeleteCartItemResponseEntity>> call({
    required DeleteCartItemParameters parameters,
  });
}
