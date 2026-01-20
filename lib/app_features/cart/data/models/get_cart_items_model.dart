import 'package:pharmacy/app_features/cart/data/models/add_to_cart_model.dart';
import 'package:pharmacy/app_features/cart/domain/entities/get_cart_items_entity.dart';

class GetCartItemsResponseModel extends GetCartItemsResponseEntity {
  const GetCartItemsResponseModel({
    super.success,
    super.message,
    super.data,
  });

  factory GetCartItemsResponseModel.fromJson(Map<String, dynamic> json) {
    return GetCartItemsResponseModel(
      success: json['success'],
      message: json['message'],
      data: json['data'] != null
          ? CartModel.fromJson(json['data'])
          : null,
    );
  }
}
