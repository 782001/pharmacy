import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:pharmacy/app_features/categories/data/models/get_products_by_category_id_model.dart';
import 'package:pharmacy/app_features/categories/domain/usecases/get_products_by_category_id_usecase.dart';
import 'package:pharmacy/config/services/injection_container.dart';

import '../../../../../core/network/api_constance.dart';

abstract class GetProductsByCategoryIdBaseRemoteDataSource {
  Future<GetProductsByCategoryResponseModel> GetProductsByCategoryId({
    required GetProductsByCategoryIdParameters parameters,
  });
}

class GetProductsByCategoryIdRemoteDataSource
    extends GetProductsByCategoryIdBaseRemoteDataSource {
  final dio = sl<Dio>();

  @override
  Future<GetProductsByCategoryResponseModel> GetProductsByCategoryId({
    required GetProductsByCategoryIdParameters parameters,
  }) async {
    try {
      debugPrint(
        'URL => ${dio.options.baseUrl + ApiConstance.getProductsByCategoryIdEndPoint}',
      );
      debugPrint('Headers => ${dio.options.headers.toString()}');

      final response = await dio.get(

             "${ApiConstance.getProductsByCategoryIdEndPoint}/${parameters.categoryId}/products",
        
      );
      return GetProductsByCategoryResponseModel.fromJson(response.data);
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
