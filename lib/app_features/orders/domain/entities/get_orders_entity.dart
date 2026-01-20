import 'package:pharmacy/app_features/cart/domain/entities/cart_entity.dart';

class GetOrdersResponseEntity {
  final bool? success;
  final String? message;
  final OrdersDataEntity? data;

  const GetOrdersResponseEntity({
    this.success,
    this.message,
    this.data,
  });
}

class OrdersDataEntity {
  final List<OrderEntity>? orders;
  final PaginationEntity? pagination;

  const OrdersDataEntity({
    this.orders,
    this.pagination,
  });
}

class OrderEntity {
  final String? id;
  final String? orderNo;
  final String? user;
  final List<OrderItemEntity>? items;
  final CouponEntity? coupon;
  final AddressEntity? billingAddress;
  final double? subtotal;
  final double? deliveryFee;
  final double? total;
  final String? phone;
  final String? paymentMethod;
  final String? status;
  final String? notes;
  final List<TrackingEntity>? tracking;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const OrderEntity({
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

class OrderItemEntity {
  final ProductEntity? product;
  final String? name;
  final double? price;
  final int? quantity;
  final String? id;

  const OrderItemEntity({
    this.product,
    this.name,
    this.price,
    this.quantity,
    this.id,
  });
}

class CouponEntity {
  final String? ref;
  final String? code;
  final double? discountAmount;

  const CouponEntity({
    this.ref,
    this.code,
    this.discountAmount,
  });
}

class AddressEntity {
  final String? line1;
  final String? line2;
  final String? city;
  final String? state;
  final String? zip;
  final String? country;

  const AddressEntity({
    this.line1,
    this.line2,
    this.city,
    this.state,
    this.zip,
    this.country,
  });
}

class TrackingEntity {
  final String? id;
  final String? status;
  final String? notes;
  final DateTime? timestamp;
  final String? by;

  const TrackingEntity({
    this.id,
    this.status,
    this.notes,
    this.timestamp,
    this.by,
  });
}

class PaginationEntity {
  final int? page;
  final int? limit;
  final int? total;
  final int? pages;

  const PaginationEntity({
    this.page,
    this.limit,
    this.total,
    this.pages,
  });
}
