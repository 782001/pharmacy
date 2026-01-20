import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:pharmacy/app_features/products/data/models/get_category_related_product_model.dart';
import 'package:pharmacy/app_features/products/domain/usecases/get_category_related_product_usecase.dart';
import 'package:pharmacy/config/services/injection_container.dart';

import '../../../../../core/network/api_constance.dart';

abstract class GetCategoryRelatedProductBaseRemoteDataSource {
  Future<GetCategoryRelatedProductResponseModel> GetCategoryRelatedProduct({
    required GetCategoryRelatedProductParameters parameters,
  });
}

class GetCategoryRelatedProductRemoteDataSource
    extends GetCategoryRelatedProductBaseRemoteDataSource {
  final dio = sl<Dio>();

  @override
  Future<GetCategoryRelatedProductResponseModel> GetCategoryRelatedProduct({
    required GetCategoryRelatedProductParameters parameters,
  }) async {
    try {
      debugPrint(
        'URL => ${dio.options.baseUrl + ApiConstance.getCategoryRelatedProductEndPoint}',
      );
      debugPrint('Headers => ${dio.options.headers.toString()}');

      final response = await dio.get(
        "${ApiConstance.getCategoryRelatedProductEndPoint}/${parameters.productId}/related",
      );
      return GetCategoryRelatedProductResponseModel.fromJson(response.data);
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
