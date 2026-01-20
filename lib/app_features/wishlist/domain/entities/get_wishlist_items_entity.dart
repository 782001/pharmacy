import 'package:pharmacy/app_features/wishlist/domain/entities/add_to_wishlist_entity.dart';

class GetWishlistItemsResponseEntity {
  final bool? success;
  final String? message;
  final WishlistEntity? data;

  const GetWishlistItemsResponseEntity({
    this.success,
    this.message,
    this.data,
  });
}
