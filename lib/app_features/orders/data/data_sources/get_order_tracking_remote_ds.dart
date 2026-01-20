import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:pharmacy/app_features/orders/data/models/get_order_tracking_model.dart';
import 'package:pharmacy/app_features/orders/domain/usecases/get_order_tracking_usecase.dart';
import 'package:pharmacy/config/services/injection_container.dart';

import '../../../../../core/network/api_constance.dart';

abstract class GetOrderTrackingBaseRemoteDataSource {
  Future<GetOrderTrackingResponseModel> GetOrderTracking({
    required GetOrderTrackingParameters parameters,
  });
}

class GetOrderTrackingRemoteDataSource
    extends GetOrderTrackingBaseRemoteDataSource {
  final dio = sl<Dio>();

  @override
  Future<GetOrderTrackingResponseModel> GetOrderTracking({
    required GetOrderTrackingParameters parameters,
  }) async {
    try {
      debugPrint(
        'URL => ${dio.options.baseUrl + ApiConstance.getOrderTrackingEndPoint}',
      );
      debugPrint('Headers => ${dio.options.headers.toString()}');

      final response = await dio.get(
        "${ApiConstance.getOrderTrackingEndPoint}/${parameters.orderId}/tracking",
      );
      return GetOrderTrackingResponseModel.fromJson(response.data);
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
