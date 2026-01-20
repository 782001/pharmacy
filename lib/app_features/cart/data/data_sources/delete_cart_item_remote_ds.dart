import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:pharmacy/app_features/cart/data/models/delete_cart_item_model.dart';
import 'package:pharmacy/app_features/cart/domain/usecases/delete_cart_item_usecase.dart';
import 'package:pharmacy/config/services/injection_container.dart';

import '../../../../../core/network/api_constance.dart';

abstract class DeleteCartItemBaseRemoteDataSource {
  Future<DeleteCartItemResponseModel> DeleteCartItem({
    required DeleteCartItemParameters parameters,
  });
}

class DeleteCartItemRemoteDataSource
    extends DeleteCartItemBaseRemoteDataSource {
  final dio = sl<Dio>();

  @override
  Future<DeleteCartItemResponseModel> DeleteCartItem({
    required DeleteCartItemParameters parameters,
  }) async {
    try {
      debugPrint(
        'URL => ${dio.options.baseUrl + ApiConstance.deleteCartItemEndPoint}',
      );
      debugPrint('Headers => ${dio.options.headers.toString()}');

    
      final response = await dio.delete(
        "${ApiConstance.deleteCartItemEndPoint}/${parameters.productId}",
        
      );
      return DeleteCartItemResponseModel.fromJson(response.data);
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
