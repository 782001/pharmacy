import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:pharmacy/app_features/wishlist/data/models/remove_from_wishlist_model.dart';
import 'package:pharmacy/app_features/wishlist/domain/usecases/remove_from_wishlist_usecase.dart';
import 'package:pharmacy/config/services/injection_container.dart';

import '../../../../../core/network/api_constance.dart';

abstract class RemoveFromWishlistBaseRemoteDataSource {
  Future<RemoveFromWishlistResponseModel> RemoveFromWishlist({
    required RemoveFromWishlistParameters parameters,
  });
}

class RemoveFromWishlistRemoteDataSource
    extends RemoveFromWishlistBaseRemoteDataSource {
  final dio = sl<Dio>();

  @override
  Future<RemoveFromWishlistResponseModel> RemoveFromWishlist({
    required RemoveFromWishlistParameters parameters,
  }) async {
    try {
      debugPrint(
        'URL => ${dio.options.baseUrl + ApiConstance.removeFromWishlistEndPoint}',
      );
      debugPrint('Headers => ${dio.options.headers.toString()}');

      final response = await dio.delete(
        // ApiConstance.RemoveFromWishlistEndPoint,
        "${ApiConstance.removeFromWishlistEndPoint}/${parameters.productId}",
      );
      return RemoveFromWishlistResponseModel.fromJson(response.data);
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
