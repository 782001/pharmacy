import 'package:pharmacy/app_features/cart/domain/entities/add_to_cart_entity.dart';
import 'package:pharmacy/app_features/cart/domain/entities/cart_entity.dart';

class GetCartItemsResponseEntity {
  final bool? success;
  final String? message;
  final CartEntity? data;

  const GetCartItemsResponseEntity({
    this.success,
    this.message,
    this.data,
  });
}
