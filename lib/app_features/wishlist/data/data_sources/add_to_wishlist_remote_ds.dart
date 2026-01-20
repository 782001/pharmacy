import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:pharmacy/app_features/wishlist/data/models/add_to_wishlist_model.dart';
import 'package:pharmacy/app_features/wishlist/domain/usecases/add_to_wishlist_usecase.dart';
import 'package:pharmacy/config/services/injection_container.dart';

import '../../../../core/network/api_constance.dart';

abstract class AddToWishlistBaseRemoteDataSource {
  Future<AddToWishlistResponseModel> AddToWishlist({
    required AddToWishlistParameters parameters,
  });
}

class AddToWishlistRemoteDataSource extends AddToWishlistBaseRemoteDataSource {
  final dio = sl<Dio>();

  @override
  Future<AddToWishlistResponseModel> AddToWishlist({
    required AddToWishlistParameters parameters,
  }) async {
    try {
      debugPrint(
        'URL => ${dio.options.baseUrl + ApiConstance.addToWishlistEndPoint}',
      );
      debugPrint('Headers => ${dio.options.headers.toString()}');

      final response = await dio.post(
        ApiConstance.addToWishlistEndPoint,

        //      "${ApiConstance.addToWishlistEndPoint}/${parameters.productId}",
       
        data: {
          'productId': parameters.productId,
        },
      );
      return AddToWishlistResponseModel.fromJson(response.data);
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
