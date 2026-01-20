import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:pharmacy/app_features/orders/data/models/create_order_model.dart';
import 'package:pharmacy/app_features/orders/domain/usecases/create_order_usecase.dart';
import 'package:pharmacy/config/services/injection_container.dart';

import '../../../../../core/network/api_constance.dart';

abstract class CreateOrderBaseRemoteDataSource {
  Future<CreateOrderResponseModel> CreateOrder({
    required CreateOrderParameters parameters,
  });
}

class CreateOrderRemoteDataSource extends CreateOrderBaseRemoteDataSource {
  final dio = sl<Dio>();

  @override
  Future<CreateOrderResponseModel> CreateOrder({
    required CreateOrderParameters parameters,
  }) async {
    try {
      debugPrint(
        'URL => ${dio.options.baseUrl + ApiConstance.createOrderEndPoint}',
      );
      debugPrint('Headers => ${dio.options.headers.toString()}');

      final response = await dio.post(
        ApiConstance.createOrderEndPoint,

        //      "${ApiConstance.createOrderEndPoint}/${parameters.productId}",
        data: {
          "billingAddress": {
            'line1': parameters.line1,
            'line2': parameters.line2,
            'city': parameters.city,
            'state': parameters.state,
            'zip': parameters.zip,
            'country': parameters.country,
          },
          'phone': parameters.phone,
          'couponCode': parameters.couponCode,
          'notes': parameters.notes,
        },
      );
      return CreateOrderResponseModel.fromJson(response.data);
    } on DioException catch (error) {
      if (error.response != null) {
        // ShowToust(Text: error.response!.data["message"]);
        throw error.response!.data;
      } else {
        throw Exception("Network error occurred");
      }
    }
  }
}
