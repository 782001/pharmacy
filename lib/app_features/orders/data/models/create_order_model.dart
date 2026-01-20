import 'package:pharmacy/app_features/orders/domain/entities/create_order_entity.dart';

class CreateOrderResponseModel extends CreateOrderResponseEntity {
  const CreateOrderResponseModel({
    super.success,
    super.message,
    super.data,
  });

  factory CreateOrderResponseModel.fromJson(Map<String, dynamic> json) {
    return CreateOrderResponseModel(
      success: json['success'],
      message: json['message'],
      data: json['data'] != null
          ? OrderDataModel.fromJson(json['data'])
          : null,
    );
  }
}

class OrderDataModel extends OrderDataEntity {
  const OrderDataModel({super.orderId});

  factory OrderDataModel.fromJson(Map<String, dynamic> json) {
    return OrderDataModel(
      orderId: json['orderId'],
    );
  }
}
