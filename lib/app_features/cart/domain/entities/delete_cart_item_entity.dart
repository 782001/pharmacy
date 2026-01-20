import 'package:pharmacy/app_features/cart/domain/entities/cart_entity.dart';

class DeleteCartItemResponseEntity {
  final bool? success;
  final String? message;
  final CartEntity? data;

  const DeleteCartItemResponseEntity({
    this.success,
    this.message,
    this.data,
  });
}
