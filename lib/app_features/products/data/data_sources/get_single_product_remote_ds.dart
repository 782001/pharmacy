import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:pharmacy/app_features/products/data/models/get_single_product_model.dart';
import 'package:pharmacy/app_features/products/domain/usecases/get_single_product_usecase.dart';
import 'package:pharmacy/config/services/injection_container.dart';

import '../../../../../core/network/api_constance.dart';

abstract class GetSingleProductBaseRemoteDataSource {
  Future<GetSingleProductResponseModel> GetSingleProduct({
    required GetSingleProductParameters parameters,
  });
}

class GetSingleProductRemoteDataSource
    extends GetSingleProductBaseRemoteDataSource {
  final dio = sl<Dio>();

  @override
  Future<GetSingleProductResponseModel> GetSingleProduct({
    required GetSingleProductParameters parameters,
  }) async {
    try {
      debugPrint(
        'URL => ${dio.options.baseUrl + ApiConstance.getSingleProductEndPoint}',
      );
      debugPrint('Headers => ${dio.options.headers.toString()}');

      final response = await dio.get(
        "${ApiConstance.getSingleProductEndPoint}/${parameters.productId}",
      );
      return GetSingleProductResponseModel.fromJson(response.data);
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
