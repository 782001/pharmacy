import 'package:pharmacy/app_features/cart/domain/entities/cart_entity.dart';

class AddToWishlistResponseEntity {
  final bool? success;
  final String? message;
  final WishlistEntity? data;

  const AddToWishlistResponseEntity({
    this.success,
    this.message,
    this.data,
  });
}
class WishlistEntity {
  final List<ProductEntity>? products;

  const WishlistEntity({
    this.products,
  });
}
