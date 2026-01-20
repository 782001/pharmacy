import 'package:dio/dio.dart';
import 'package:pharmacy/app_features/reviews/data/models/get_reviews_model.dart';
import 'package:pharmacy/app_features/reviews/domain/usecases/get_reviews_usecase.dart';
import 'package:pharmacy/core/utils/app_strings.dart';
import 'package:flutter/foundation.dart';
import '../../../../../core/network/api_constance.dart';
import 'package:flutter/foundation.dart';
import 'package:pharmacy/config/services/injection_container.dart';

abstract class GetReviewsBaseRemoteDataSource {
  Future<GetReviewsResponseModel> GetReviews({
    required GetReviewsParameters parameters,
  });
}


class GetReviewsRemoteDataSource
    extends GetReviewsBaseRemoteDataSource {

final dio = sl<Dio>();

  @override
  Future<GetReviewsResponseModel> GetReviews({
    required GetReviewsParameters parameters,
  }) async {
    try{
   
      debugPrint(
          'URL => ${dio.options.baseUrl + ApiConstance.getReviewsEndPoint}');
      debugPrint('Headers => ${dio.options.headers.toString()}');

       final response = await dio.get(
      ApiConstance.getReviewsEndPoint,

    );
     return GetReviewsResponseModel.fromJson(response.data);  }on DioError catch (error) {
      if (error.response != null) {
        // ShowToust(Text: error.response!.data["message"]);
        throw error.response!.data;
      } else {
        throw Exception("Network error occurred");
      }
    }
   

 
  }
}

