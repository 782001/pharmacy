import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:pharmacy/app_features/products/data/models/get_featured_product_model.dart';
import 'package:pharmacy/app_features/products/domain/usecases/get_featured_product_usecase.dart';
import 'package:pharmacy/config/services/injection_container.dart';

import '../../../../../core/network/api_constance.dart';

abstract class GetFeaturedProductBaseRemoteDataSource {
  Future<GetFeaturedProductResponseModel> GetFeaturedProduct({
    required GetFeaturedProductParameters parameters,
  });
}

class GetFeaturedProductRemoteDataSource
    extends GetFeaturedProductBaseRemoteDataSource {
  final dio = sl<Dio>();

  @override
  Future<GetFeaturedProductResponseModel> GetFeaturedProduct({
    required GetFeaturedProductParameters parameters,
  }) async {
    try {
      debugPrint(
        'URL => ${dio.options.baseUrl + ApiConstance.getFeaturedProductEndPoint}',
      );
      debugPrint('Headers => ${dio.options.headers.toString()}');

      final response = await dio.get(ApiConstance.getFeaturedProductEndPoint);
      return GetFeaturedProductResponseModel.fromJson(response.data);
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
