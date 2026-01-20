import 'package:pharmacy/app_features/cart/data/models/add_to_cart_model.dart';
import 'package:pharmacy/app_features/orders/domain/entities/get_single_order_detailes_entity.dart';

class GetSingleOrderDetailsResponseModel
    extends GetSingleOrderDetailsResponseEntity {
  const GetSingleOrderDetailsResponseModel({
    super.success,
    super.message,
    super.data,
  });

  factory GetSingleOrderDetailsResponseModel.fromJson(
    Map<String, dynamic> json,
  ) {
    return GetSingleOrderDetailsResponseModel(
      success: json['success'],
      message: json['message'],
      data: json['data'] != null
          ? SingleOrderDataModel.fromJson(json['data'])
          : null,
    );
  }
}

class SingleOrderDataModel extends SingleOrderDataEntity {
  const SingleOrderDataModel({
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

  factory SingleOrderDataModel.fromJson(Map<String, dynamic> json) {
    return SingleOrderDataModel(
      id: json['_id'],
      orderNo: json['orderNo'],
      user: json['user'] != null ? UserModel.fromJson(json['user']) : null,
      items: (json['items'] as List<dynamic>?)
          ?.map((e) => SingleOrderItemModel.fromJson(e))
          .toList(),
      coupon: json['coupon'] != null
          ? SingleCouponModel.fromJson(json['coupon'])
          : null,
      billingAddress: json['billingAddress'] != null
          ? SingleAddressModel.fromJson(json['billingAddress'])
          : null,
      subtotal: (json['subtotal'] as num?)?.toDouble(),
      deliveryFee: (json['deliveryFee'] as num?)?.toDouble(),
      total: (json['total'] as num?)?.toDouble(),
      phone: json['phone'],
      paymentMethod: json['paymentMethod'],
      status: json['status'],
      notes: json['notes'],
      tracking: (json['tracking'] as List<dynamic>?)
          ?.map((e) => SingleTrackingModel.fromJson(e))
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

class UserModel extends UserEntity {
  const UserModel({super.id, super.fullname, super.email});

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['_id'],
      fullname: json['fullname'],
      email: json['email'],
    );
  }
}

class SingleOrderItemModel extends SingleOrderItemEntity {
  const SingleOrderItemModel({
    super.product,
    super.name,
    super.price,
    super.quantity,
    super.id,
  });

  factory SingleOrderItemModel.fromJson(Map<String, dynamic> json) {
    return SingleOrderItemModel(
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

class SingleCouponModel extends SingleCouponEntity {
  const SingleCouponModel({super.ref, super.code, super.discountAmount});

  factory SingleCouponModel.fromJson(Map<String, dynamic> json) {
    return SingleCouponModel(
      ref: json['ref'],
      code: json['code'],
      discountAmount: (json['discountAmount'] as num?)?.toDouble(),
    );
  }
}

class SingleAddressModel extends SingleAddressEntity {
  const SingleAddressModel({
    super.line1,
    super.line2,
    super.city,
    super.state,
    super.zip,
    super.country,
  });

  factory SingleAddressModel.fromJson(Map<String, dynamic> json) {
    return SingleAddressModel(
      line1: json['line1'],
      line2: json['line2'],
      city: json['city'],
      state: json['state'],
      zip: json['zip'],
      country: json['country'],
    );
  }
}

class SingleTrackingModel extends SingleTrackingEntity {
  const SingleTrackingModel({
    super.id,
    super.status,
    super.notes,
    super.timestamp,
    super.by,
  });

  factory SingleTrackingModel.fromJson(Map<String, dynamic> json) {
    return SingleTrackingModel(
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
