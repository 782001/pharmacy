import 'package:dio/dio.dart';
import 'package:pharmacy/app_features/products/data/models/get_product_review_model.dart';
import 'package:pharmacy/app_features/products/domain/usecases/get_product_review_usecase.dart';
import 'package:pharmacy/core/utils/app_strings.dart';
import 'package:flutter/foundation.dart';
import '../../../../../core/network/api_constance.dart';
import 'package:flutter/foundation.dart';
import 'package:pharmacy/config/services/injection_container.dart';

abstract class GetProductReviewBaseRemoteDataSource {
  Future<GetProductReviewResponseModel> GetProductReview({
    required GetProductReviewParameters parameters,
  });
}


class GetProductReviewRemoteDataSource
    extends GetProductReviewBaseRemoteDataSource {

final dio = sl<Dio>();

  @override
  Future<GetProductReviewResponseModel> GetProductReview({
    required GetProductReviewParameters parameters,
  }) async {
    try{
   
      debugPrint(
          'URL => ${dio.options.baseUrl + ApiConstance.getProductReviewEndPoint}');
      debugPrint('Headers => ${dio.options.headers.toString()}');

       final response = await dio.get(
           "${ApiConstance.getProductReviewEndPoint}/${parameters.productId}/reviews",

    );
     return GetProductReviewResponseModel.fromJson(response.data);  }on DioError catch (error) {
      if (error.response != null) {
        // ShowToust(Text: error.response!.data["message"]);
        throw error.response!.data;
      } else {
        throw Exception("Network error occurred");
      }
    }
   

 
  }
}

