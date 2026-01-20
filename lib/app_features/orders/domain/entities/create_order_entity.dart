class CreateOrderResponseEntity {
  final bool? success;
  final String? message;
  final OrderDataEntity? data;

  const CreateOrderResponseEntity({
    this.success,
    this.message,
    this.data,
  });
}

class OrderDataEntity {
  final String? orderId;

  const OrderDataEntity({this.orderId});
}
