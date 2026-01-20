import 'package:pharmacy/app_features/cart/domain/entities/add_to_cart_entity.dart';
import 'package:pharmacy/app_features/cart/domain/entities/cart_entity.dart';

class AddToCartResponseModel extends AddToCartResponseEntity {
  const AddToCartResponseModel({
    super.success,
    super.message,
    super.data,
  });

  factory AddToCartResponseModel.fromJson(Map<String, dynamic> json) {
    return AddToCartResponseModel(
      success: json['success'],
      message: json['message'],
      data: json['data'] != null
          ? CartModel.fromJson(json['data'])
          : null,
    );
  }
}
class CartModel extends CartEntity {
  const CartModel({
    super.items,
    super.coupon,
    super.subtotal,
    super.deliveryFee,
    super.discount,
    super.total,
  });

  factory CartModel.fromJson(Map<String, dynamic> json) {
    return CartModel(
      items: (json['items'] as List<dynamic>?)
          ?.map((e) => CartItemModel.fromJson(e))
          .toList() ?? [],
      coupon: json['coupon'],
      subtotal: (json['subtotal'] as num?)?.toDouble(),
      deliveryFee: (json['deliveryFee'] as num?)?.toDouble(),
      discount: (json['discount'] as num?)?.toDouble(),
      total: (json['total'] as num?)?.toDouble(),
    );
  }
}
class CartItemModel extends CartItemEntity {
  const CartItemModel({
    super.product,
    super.priceAtPurchase,
    super.quantity,
    super.id,
  });

  factory CartItemModel.fromJson(Map<String, dynamic> json) {
    return CartItemModel(
      product: json['product'] != null
          ? ProductModel.fromJson(json['product'])
          : null,
      priceAtPurchase: (json['priceAtPurchase'] as num?)?.toDouble(),
      quantity: json['quantity'],
      id: json['_id'],
    );
  }
}
class ProductModel extends ProductEntity {
  const ProductModel({
    super.id,
    super.name,
    super.images,
    super.price,
    super.discountPrice,
    super.stock,
    super.isActive,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['_id'],
      name: json['name'],
      images: (json['images'] as List<dynamic>?)
          ?.map((e) => e.toString())
          .toList() ?? [],
      price: (json['price'] as num?)?.toDouble(),
      discountPrice: (json['discountPrice'] as num?)?.toDouble(),
      stock: json['stock'],
      isActive: json['isActive'],
    );
  }
}
