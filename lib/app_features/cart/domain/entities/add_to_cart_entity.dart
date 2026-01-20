import 'package:pharmacy/app_features/cart/domain/entities/cart_entity.dart';

class AddToCartResponseEntity {
  final bool? success;
  final String? message;
  final CartEntity? data;

  const AddToCartResponseEntity({
    this.success,
    this.message,
    this.data,
  });
}
