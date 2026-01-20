import 'package:dio/dio.dart';
import 'package:pharmacy/app_features/categories/data/models/get_all_categories_model.dart';
import 'package:pharmacy/app_features/categories/domain/usecases/get_all_categories_usecase.dart';
import 'package:pharmacy/core/utils/app_strings.dart';
import 'package:flutter/foundation.dart';
import '../../../../../core/network/api_constance.dart';
import 'package:flutter/foundation.dart';
import 'package:pharmacy/config/services/injection_container.dart';

abstract class GetAllCategoriesBaseRemoteDataSource {
  Future<GetAllCategoriesResponseModel> GetAllCategories({
    required GetAllCategoriesParameters parameters,
  });
}


class GetAllCategoriesRemoteDataSource
    extends GetAllCategoriesBaseRemoteDataSource {

final dio = sl<Dio>();

  @override
  Future<GetAllCategoriesResponseModel> GetAllCategories({
    required GetAllCategoriesParameters parameters,
  }) async {
    try{
   
      debugPrint(
          'URL => ${dio.options.baseUrl + ApiConstance.getAllCategoriesEndPoint}');
      debugPrint('Headers => ${dio.options.headers.toString()}');

       final response = await dio.get(
      ApiConstance.getAllCategoriesEndPoint,
    );
     return GetAllCategoriesResponseModel.fromJson(response.data);  }on DioError catch (error) {
      if (error.response != null) {
        // ShowToust(Text: error.response!.data["message"]);
        throw error.response!.data;
      } else {
        throw Exception("Network error occurred");
      }
    }
   

 
  }
}

