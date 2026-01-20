import 'package:dio/dio.dart';
import 'package:pharmacy/app_features/reviews/data/models/submit_review_model.dart';
import 'package:pharmacy/app_features/reviews/domain/usecases/submit_review_usecase.dart';
import 'package:pharmacy/core/utils/app_strings.dart';
import 'package:flutter/foundation.dart';
import '../../../../../core/network/api_constance.dart';
import 'package:flutter/foundation.dart';
import 'package:pharmacy/config/services/injection_container.dart';

abstract class SubmitReviewBaseRemoteDataSource {
  Future<SubmitReviewResponseModel> SubmitReview({
    required SubmitReviewParameters parameters,
  });
}


class SubmitReviewRemoteDataSource
    extends SubmitReviewBaseRemoteDataSource {

final dio = sl<Dio>();

  @override
  Future<SubmitReviewResponseModel> SubmitReview({
    required SubmitReviewParameters parameters,
  }) async {
    try{
   
      debugPrint(
          'URL => ${dio.options.baseUrl + ApiConstance.submitReviewEndPoint}');
      debugPrint('Headers => ${dio.options.headers.toString()}');

       final response = await dio.post(
      ApiConstance.submitReviewEndPoint,

       
      data: {
        'productId': parameters.productId,
        'rating': parameters.rating,
        'title': parameters.title,
        'body': parameters.body   
           },
    );
     return SubmitReviewResponseModel.fromJson(response.data);  }on DioError catch (error) {
      if (error.response != null) {
        // ShowToust(Text: error.response!.data["message"]);
        throw error.response!.data;
      } else {
        throw Exception("Network error occurred");
      }
    }
   

 
  }
}

