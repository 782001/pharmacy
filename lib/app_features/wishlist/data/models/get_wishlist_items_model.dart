import 'package:pharmacy/app_features/wishlist/data/models/add_to_wishlist_model.dart';
import 'package:pharmacy/app_features/wishlist/domain/entities/get_wishlist_items_entity.dart';

class GetWishlistItemsResponseModel extends GetWishlistItemsResponseEntity {
  const GetWishlistItemsResponseModel({
    super.success,
    super.message,
    super.data,
  });

  factory GetWishlistItemsResponseModel.fromJson(Map<String, dynamic> json) {
    return GetWishlistItemsResponseModel(
      success: json['success'],
      message: json['message'],
      data: json['data'] != null ? WishlistModel.fromJson(json['data']) : null,
    );
  }
}
