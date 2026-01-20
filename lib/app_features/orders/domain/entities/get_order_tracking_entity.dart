class GetOrderTrackingResponseEntity {
  final bool? success;
  final String? message;
  final OrderTrackingDataEntity? data;

  const GetOrderTrackingResponseEntity({
    this.success,
    this.message,
    this.data,
  });
}

class OrderTrackingDataEntity {
  final String? orderNo;
  final String? status;
  final List<OrderTrackingItemEntity>? tracking;

  const OrderTrackingDataEntity({
    this.orderNo,
    this.status,
    this.tracking,
  });
}

class OrderTrackingItemEntity {
  final String? id;
  final String? status;
  final String? notes;
  final DateTime? timestamp;
  final String? by;

  const OrderTrackingItemEntity({
    this.id,
    this.status,
    this.notes,
    this.timestamp,
    this.by,
  });
}
