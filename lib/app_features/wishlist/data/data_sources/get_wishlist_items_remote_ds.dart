import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:pharmacy/app_features/wishlist/data/models/get_wishlist_items_model.dart';
import 'package:pharmacy/config/services/injection_container.dart';
import 'package:pharmacy/core/base_usecase/base_usecase.dart';

import '../../../../../core/network/api_constance.dart';

abstract class GetWishlistItemsBaseRemoteDataSource {
  Future<GetWishlistItemsResponseModel> GetWishlistItems({
    required NoParemeters parameters,
  });
}

class GetWishlistItemsRemoteDataSource
    extends GetWishlistItemsBaseRemoteDataSource {
  final dio = sl<Dio>();

  @override
  Future<GetWishlistItemsResponseModel> GetWishlistItems({
    required NoParemeters parameters,
  }) async {
    try {
      debugPrint(
        'URL => ${dio.options.baseUrl + ApiConstance.getWishlistItemsEndPoint}',
      );
      debugPrint('Headers => ${dio.options.headers.toString()}');

      final response = await dio.get(
        ApiConstance.getWishlistItemsEndPoint,

        //      "${ApiConstance.getWishlistItemsEndPoint}/${parameters.productId}",
      );
      return GetWishlistItemsResponseModel.fromJson(response.data);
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
