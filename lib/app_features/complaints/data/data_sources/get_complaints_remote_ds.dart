import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:pharmacy/app_features/complaints/data/models/get_complaints_model.dart';
import 'package:pharmacy/app_features/complaints/domain/usecases/get_complaints_usecase.dart';
import 'package:pharmacy/config/services/injection_container.dart';

import '../../../../../core/network/api_constance.dart';

abstract class GetComplaintsBaseRemoteDataSource {
  Future<GetComplaintsResponseModel> GetComplaints({
    required GetComplaintsParameters parameters,
  });
}

class GetComplaintsRemoteDataSource extends GetComplaintsBaseRemoteDataSource {
  final dio = sl<Dio>();

  @override
  Future<GetComplaintsResponseModel> GetComplaints({
    required GetComplaintsParameters parameters,
  }) async {
    try {
      debugPrint(
        'URL => ${dio.options.baseUrl + ApiConstance.getComplaintsEndPoint}',
      );
      debugPrint('Headers => ${dio.options.headers.toString()}');

      final response = await dio.get(ApiConstance.getComplaintsEndPoint);
      return GetComplaintsResponseModel.fromJson(response.data);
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
