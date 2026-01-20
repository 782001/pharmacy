import 'package:pharmacy/app_features/cart/domain/entities/cart_entity.dart';

class GetSingleOrderDetailsResponseEntity {
  final bool? success;
  final String? message;
  final SingleOrderDataEntity? data;

  const GetSingleOrderDetailsResponseEntity({
    this.success,
    this.message,
    this.data,
  });
}

class SingleOrderDataEntity {
  final String? id;
  final String? orderNo;
  final UserEntity? user;
  final List<SingleOrderItemEntity>? items;
  final SingleCouponEntity? coupon;
  final SingleAddressEntity? billingAddress;
  final double? subtotal;
  final double? deliveryFee;
  final double? total;
  final String? phone;
  final String? paymentMethod;
  final String? status;
  final String? notes;
  final List<SingleTrackingEntity>? tracking;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const SingleOrderDataEntity({
    this.id,
    this.orderNo,
    this.user,
    this.items,
    this.coupon,
    this.billingAddress,
    this.subtotal,
    this.deliveryFee,
    this.total,
    this.phone,
    this.paymentMethod,
    this.status,
    this.notes,
    this.tracking,
    this.createdAt,
    this.updatedAt,
  });
}

class UserEntity {
  final String? id;
  final String? fullname;
  final String? email;

  const UserEntity({
    this.id,
    this.fullname,
    this.email,
  });
}

class SingleOrderItemEntity {
  final ProductEntity? product;
  final String? name;
  final double? price;
  final int? quantity;
  final String? id;

  const SingleOrderItemEntity({
    this.product,
    this.name,
    this.price,
    this.quantity,
    this.id,
  });
}

class SingleCouponEntity {
  final String? ref;
  final String? code;
  final double? discountAmount;

  const SingleCouponEntity({
    this.ref,
    this.code,
    this.discountAmount,
  });
}

class SingleAddressEntity {
  final String? line1;
  final String? line2;
  final String? city;
  final String? state;
  final String? zip;
  final String? country;

  const SingleAddressEntity({
    this.line1,
    this.line2,
    this.city,
    this.state,
    this.zip,
    this.country,
  });
}

class SingleTrackingEntity {
  final String? id;
  final String? status;
  final String? notes;
  final DateTime? timestamp;
  final String? by;

  const SingleTrackingEntity({
    this.id,
    this.status,
    this.notes,
    this.timestamp,
    this.by,
  });
}
