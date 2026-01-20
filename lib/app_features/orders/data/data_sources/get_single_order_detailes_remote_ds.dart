import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:pharmacy/app_features/orders/data/models/get_single_order_detailes_model.dart';
import 'package:pharmacy/app_features/orders/domain/usecases/get_single_order_detailes_usecase.dart';
import 'package:pharmacy/config/services/injection_container.dart';

import '../../../../../core/network/api_constance.dart';

abstract class GetSingleOrderDetailesBaseRemoteDataSource {
  Future<GetSingleOrderDetailsResponseModel> GetSingleOrderDetailes({
    required GetSingleOrderDetailesParameters parameters,
  });
}

class GetSingleOrderDetailesRemoteDataSource
    extends GetSingleOrderDetailesBaseRemoteDataSource {
  final dio = sl<Dio>();

  @override
  Future<GetSingleOrderDetailsResponseModel> GetSingleOrderDetailes({
    required GetSingleOrderDetailesParameters parameters,
  }) async {
    try {
      debugPrint(
        'URL => ${dio.options.baseUrl + ApiConstance.getSingleOrderDetailesEndPoint}',
      );
      debugPrint('Headers => ${dio.options.headers.toString()}');

      final response = await dio.get(
        // ApiConstance.getSingleOrderDetailesEndPoint,
        "${ApiConstance.getSingleOrderDetailesEndPoint}/${parameters.orderId}",
      );
      return GetSingleOrderDetailsResponseModel.fromJson(response.data);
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
