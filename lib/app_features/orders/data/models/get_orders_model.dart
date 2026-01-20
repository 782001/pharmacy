import 'package:pharmacy/app_features/cart/data/models/add_to_cart_model.dart';
import 'package:pharmacy/app_features/orders/domain/entities/get_orders_entity.dart';

class GetOrdersResponseModel extends GetOrdersResponseEntity {
  const GetOrdersResponseModel({super.success, super.message, super.data});

  factory GetOrdersResponseModel.fromJson(Map<String, dynamic> json) {
    return GetOrdersResponseModel(
      success: json['success'],
      message: json['message'],
      data: json['data'] != null
          ? OrdersDataModel.fromJson(json['data'])
          : null,
    );
  }
}

class OrdersDataModel extends OrdersDataEntity {
  const OrdersDataModel({super.orders, super.pagination});

  factory OrdersDataModel.fromJson(Map<String, dynamic> json) {
    return OrdersDataModel(
      orders: (json['orders'] as List<dynamic>?)
          ?.map((e) => OrderModel.fromJson(e))
          .toList(),
      pagination: json['pagination'] != null
          ? PaginationModel.fromJson(json['pagination'])
          : null,
    );
  }
}

class OrderModel extends OrderEntity {
  const OrderModel({
    super.id,
    super.orderNo,
    super.user,
    super.items,
    super.coupon,
    super.billingAddress,
    super.subtotal,
    super.deliveryFee,
    super.total,
    super.phone,
    super.paymentMethod,
    super.status,
    super.notes,
    super.tracking,
    super.createdAt,
    super.updatedAt,
  });

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
      id: json['_id'],
      orderNo: json['orderNo'],
      user: json['user'],
      items: (json['items'] as List<dynamic>?)
          ?.map((e) => OrderItemModel.fromJson(e))
          .toList(),
      coupon: json['coupon'] != null
          ? CouponModel.fromJson(json['coupon'])
          : null,
      billingAddress: json['billingAddress'] != null
          ? AddressModel.fromJson(json['billingAddress'])
          : null,
      subtotal: (json['subtotal'] as num?)?.toDouble(),
      deliveryFee: (json['deliveryFee'] as num?)?.toDouble(),
      total: (json['total'] as num?)?.toDouble(),
      phone: json['phone'],
      paymentMethod: json['paymentMethod'],
      status: json['status'],
      notes: json['notes'],
      tracking: (json['tracking'] as List<dynamic>?)
          ?.map((e) => TrackingModel.fromJson(e))
          .toList(),
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'])
          : null,
      updatedAt: json['updatedAt'] != null
          ? DateTime.parse(json['updatedAt'])
          : null,
    );
  }
}

class OrderItemModel extends OrderItemEntity {
  const OrderItemModel({
    super.product,
    super.name,
    super.price,
    super.quantity,
    super.id,
  });

  factory OrderItemModel.fromJson(Map<String, dynamic> json) {
    return OrderItemModel(
      product: json['product'] != null
          ? ProductModel.fromJson(json['product'])
          : null,
      name: json['name'],
      price: (json['price'] as num?)?.toDouble(),
      quantity: json['quantity'],
      id: json['_id'],
    );
  }
}

class CouponModel extends CouponEntity {
  const CouponModel({super.ref, super.code, super.discountAmount});

  factory CouponModel.fromJson(Map<String, dynamic> json) {
    return CouponModel(
      ref: json['ref'],
      code: json['code'],
      discountAmount: (json['discountAmount'] as num?)?.toDouble(),
    );
  }
}

class AddressModel extends AddressEntity {
  const AddressModel({
    super.line1,
    super.line2,
    super.city,
    super.state,
    super.zip,
    super.country,
  });

  factory AddressModel.fromJson(Map<String, dynamic> json) {
    return AddressModel(
      line1: json['line1'],
      line2: json['line2'],
      city: json['city'],
      state: json['state'],
      zip: json['zip'],
      country: json['country'],
    );
  }
}

class TrackingModel extends TrackingEntity {
  const TrackingModel({
    super.id,
    super.status,
    super.notes,
    super.timestamp,
    super.by,
  });

  factory TrackingModel.fromJson(Map<String, dynamic> json) {
    return TrackingModel(
      id: json['_id'],
      status: json['status'],
      notes: json['notes'],
      timestamp: json['timestamp'] != null
          ? DateTime.parse(json['timestamp'])
          : null,
      by: json['by'],
    );
  }
}

class PaginationModel extends PaginationEntity {
  const PaginationModel({super.page, super.limit, super.total, super.pages});

  factory PaginationModel.fromJson(Map<String, dynamic> json) {
    return PaginationModel(
      page: json['page'],
      limit: json['limit'],
      total: json['total'],
      pages: json['pages'],
    );
  }
}
