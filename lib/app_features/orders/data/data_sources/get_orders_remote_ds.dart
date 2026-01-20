import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:pharmacy/app_features/orders/data/models/get_orders_model.dart';
import 'package:pharmacy/app_features/orders/domain/usecases/get_orders_usecase.dart';
import 'package:pharmacy/config/services/injection_container.dart';

import '../../../../../core/network/api_constance.dart';

abstract class GetOrdersBaseRemoteDataSource {
  Future<GetOrdersResponseModel> GetOrders({
    required GetOrdersParameters parameters,
  });
}

class GetOrdersRemoteDataSource extends GetOrdersBaseRemoteDataSource {
  final dio = sl<Dio>();

  @override
  Future<GetOrdersResponseModel> GetOrders({
    required GetOrdersParameters parameters,
  }) async {
    try {
      debugPrint(
        'URL => ${dio.options.baseUrl + ApiConstance.getOrdersEndPoint}',
      );
      debugPrint('Headers => ${dio.options.headers.toString()}');

      final response = await dio.get(ApiConstance.getOrdersEndPoint);
      return GetOrdersResponseModel.fromJson(response.data);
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
