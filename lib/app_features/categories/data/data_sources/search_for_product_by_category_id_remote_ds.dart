import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:pharmacy/app_features/categories/data/models/search_for_product_by_category_id_model.dart';
import 'package:pharmacy/app_features/categories/domain/usecases/search_for_product_by_category_id_usecase.dart';
import 'package:pharmacy/config/services/injection_container.dart';

import '../../../../../core/network/api_constance.dart';

abstract class SearchForProductByCategoryIdBaseRemoteDataSource {
  Future<SearchForProductByCategoryIdResponseModel>
  SearchForProductByCategoryId({
    required SearchForProductByCategoryIdParameters parameters,
  });
}

class SearchForProductByCategoryIdRemoteDataSource
    extends SearchForProductByCategoryIdBaseRemoteDataSource {
  final dio = sl<Dio>();

  @override
  Future<SearchForProductByCategoryIdResponseModel>
  SearchForProductByCategoryId({
    required SearchForProductByCategoryIdParameters parameters,
  }) async {
    try {
      debugPrint(
        'URL => ${dio.options.baseUrl + ApiConstance.searchForProductByCategoryIdEndPoint}',
      );
      debugPrint('Headers => ${dio.options.headers.toString()}');

      final response = await dio.get(
        "${ApiConstance.searchForProductByCategoryIdEndPoint}/${parameters.categoryId}/search?q=${parameters.q}",
      );
      return SearchForProductByCategoryIdResponseModel.fromJson(response.data);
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
