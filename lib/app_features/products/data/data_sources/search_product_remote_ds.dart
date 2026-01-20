import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:pharmacy/app_features/products/data/models/search_product_model.dart';
import 'package:pharmacy/app_features/products/domain/usecases/search_product_usecase.dart';
import 'package:pharmacy/config/services/injection_container.dart';

import '../../../../../core/network/api_constance.dart';

abstract class SearchProductBaseRemoteDataSource {
  Future<SearchProductResponseModel> SearchProduct({
    required SearchProductParameters parameters,
  });
}

class SearchProductRemoteDataSource extends SearchProductBaseRemoteDataSource {
  final dio = sl<Dio>();

  @override
  Future<SearchProductResponseModel> SearchProduct({
    required SearchProductParameters parameters,
  }) async {
    try {
      debugPrint(
        'URL => ${dio.options.baseUrl + ApiConstance.searchProductEndPoint}',
      );
      debugPrint('Headers => ${dio.options.headers.toString()}');

      final response = await dio.get(
        ApiConstance.searchProductEndPoint,

        queryParameters: {'q': parameters.q},
      );
      return SearchProductResponseModel.fromJson(response.data);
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
