
import 'package:pharmacy/app_features/cart/data/models/add_to_cart_model.dart';
import 'package:pharmacy/app_features/wishlist/domain/entities/add_to_wishlist_entity.dart';

class AddToWishlistResponseModel extends AddToWishlistResponseEntity {
  const AddToWishlistResponseModel({
    super.success,
    super.message,
    super.data,
  });

  factory AddToWishlistResponseModel.fromJson(Map<String, dynamic> json) {
    return AddToWishlistResponseModel(
      success: json['success'],
      message: json['message'],
      data: json['data'] != null
          ? WishlistModel.fromJson(json['data'])
          : null,
    );
  }
}
class WishlistModel extends WishlistEntity {
  const WishlistModel({
    super.products,
  });

  factory WishlistModel.fromJson(Map<String, dynamic> json) {
    return WishlistModel(
      products: (json['products'] as List<dynamic>?)
          ?.map((e) => ProductModel.fromJson(e))
          .toList() ?? [],
    );
  }
}
