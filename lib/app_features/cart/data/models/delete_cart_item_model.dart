import 'package:pharmacy/app_features/cart/data/models/add_to_cart_model.dart';
import 'package:pharmacy/app_features/cart/domain/entities/delete_cart_item_entity.dart';

class DeleteCartItemResponseModel extends DeleteCartItemResponseEntity {
  const DeleteCartItemResponseModel({super.success, super.message, super.data});

  factory DeleteCartItemResponseModel.fromJson(Map<String, dynamic> json) {
    return DeleteCartItemResponseModel(
      success: json['success'],
      message: json['message'],
      data: json['data'] != null ? CartModel.fromJson(json['data']) : null,
    );
  }
}
