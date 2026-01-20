
import 'package:pharmacy/app_features/wishlist/data/models/add_to_wishlist_model.dart';
import 'package:pharmacy/app_features/wishlist/domain/entities/remove_from_wishlist_entity.dart';
class RemoveFromWishlistResponseModel
    extends RemoveFromWishlistResponseEntity {
  const RemoveFromWishlistResponseModel({
    super.success,
    super.message,
    super.data,
  });

  factory RemoveFromWishlistResponseModel.fromJson(
      Map<String, dynamic> json) {
    return RemoveFromWishlistResponseModel(
      success: json['success'],
      message: json['message'],
      data: json['data'] != null
          ? WishlistModel.fromJson(json['data'])
          : null,
    );
  }
}
