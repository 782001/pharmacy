import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:pharmacy/config/services/injection_container.dart';

import '../../../../../core/network/api_constance.dart';
import '../../domain/usecases/add_to_cart_usecase.dart';
import '../models/add_to_cart_model.dart';

abstract class AddToCartBaseRemoteDataSource {
  Future<AddToCartResponseModel> AddToCart({
    required AddToCartParameters parameters,
  });
}

class AddToCartRemoteDataSource extends AddToCartBaseRemoteDataSource {
  final dio = sl<Dio>();

  @override
  Future<AddToCartResponseModel> AddToCart({
    required AddToCartParameters parameters,
  }) async {
    try {
      debugPrint(
        'URL => ${dio.options.baseUrl + ApiConstance.addToCartEndPoint}',
      );
      debugPrint('Headers => ${dio.options.headers.toString()}');

      final response = await dio.post(
        ApiConstance.addToCartEndPoint,
       
        data: {
          'productId': parameters.productId,
          'quantity': parameters.quantity,
        },
      );
      return AddToCartResponseModel.fromJson(response.data);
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
