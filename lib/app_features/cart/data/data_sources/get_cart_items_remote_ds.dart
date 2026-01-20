import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:pharmacy/app_features/cart/data/models/get_cart_items_model.dart';
import 'package:pharmacy/config/services/injection_container.dart';
import 'package:pharmacy/core/base_usecase/base_usecase.dart';

import '../../../../../core/network/api_constance.dart';

abstract class GetCartItemsBaseRemoteDataSource {
  Future<GetCartItemsResponseModel> GetCartItems({
    required NoParemeters parameters,
  });
}

class GetCartItemsRemoteDataSource extends GetCartItemsBaseRemoteDataSource {
  final dio = sl<Dio>();

  @override
  Future<GetCartItemsResponseModel> GetCartItems({
    required NoParemeters parameters,
  }) async {
    try {
      debugPrint(
        'URL => ${dio.options.baseUrl + ApiConstance.getCartItemsEndPoint}',
      );
      debugPrint('Headers => ${dio.options.headers.toString()}');

      final response = await dio.get(ApiConstance.getCartItemsEndPoint);
      return GetCartItemsResponseModel.fromJson(response.data);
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
