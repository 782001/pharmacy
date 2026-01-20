class CartEntity {
  final List<CartItemEntity>? items;
  final dynamic coupon;
  final double? subtotal;
  final double? deliveryFee;
  final double? discount;
  final double? total;

  const CartEntity({
    this.items,
    this.coupon,
    this.subtotal,
    this.deliveryFee,
    this.discount,
    this.total,
  });
}
class CartItemEntity {
  final ProductEntity? product;
  final double? priceAtPurchase;
  final int? quantity;
  final String? id;

  const CartItemEntity({
    this.product,
    this.priceAtPurchase,
    this.quantity,
    this.id,
  });
}
class ProductEntity {
  final String? id;
  final String? name;
  final List<String>? images;
  final double? price;
  final double? discountPrice;
  final int? stock;
  final bool? isActive;

  const ProductEntity({
    this.id,
    this.name,
    this.images,
    this.price,
    this.discountPrice,
    this.stock,
    this.isActive,
  });
}
