import 'package:pharmacy/app_features/orders/domain/entities/get_order_tracking_entity.dart';

class GetOrderTrackingResponseModel extends GetOrderTrackingResponseEntity {
  const GetOrderTrackingResponseModel({
    super.success,
    super.message,
    super.data,
  });

  factory GetOrderTrackingResponseModel.fromJson(Map<String, dynamic> json) {
    return GetOrderTrackingResponseModel(
      success: json['success'],
      message: json['message'],
      data: json['data'] != null
          ? OrderTrackingDataModel.fromJson(json['data'])
          : null,
    );
  }
}

class OrderTrackingDataModel extends OrderTrackingDataEntity {
  const OrderTrackingDataModel({super.orderNo, super.status, super.tracking});

  factory OrderTrackingDataModel.fromJson(Map<String, dynamic> json) {
    return OrderTrackingDataModel(
      orderNo: json['orderNo'],
      status: json['status'],
      tracking: (json['tracking'] as List<dynamic>?)
          ?.map((e) => OrderTrackingItemModel.fromJson(e))
          .toList(),
    );
  }
}

class OrderTrackingItemModel extends OrderTrackingItemEntity {
  const OrderTrackingItemModel({
    super.id,
    super.status,
    super.notes,
    super.timestamp,
    super.by,
  });

  factory OrderTrackingItemModel.fromJson(Map<String, dynamic> json) {
    return OrderTrackingItemModel(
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
