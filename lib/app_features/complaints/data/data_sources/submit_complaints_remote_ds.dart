import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:pharmacy/app_features/complaints/data/models/submit_complaints_model.dart';
import 'package:pharmacy/app_features/complaints/domain/usecases/submit_complaints_usecase.dart';
import 'package:pharmacy/config/services/injection_container.dart';

import '../../../../../core/network/api_constance.dart';

abstract class SubmitComplaintsBaseRemoteDataSource {
  Future<SubmitComplaintResponseModel> SubmitComplaints({
    required SubmitComplaintsParameters parameters,
  });
}

class SubmitComplaintsRemoteDataSource
    extends SubmitComplaintsBaseRemoteDataSource {
  final dio = sl<Dio>();

  @override
  Future<SubmitComplaintResponseModel> SubmitComplaints({
    required SubmitComplaintsParameters parameters,
  }) async {
    try {
      debugPrint(
        'URL => ${dio.options.baseUrl + ApiConstance.submitComplaintsEndPoint}',
      );
      debugPrint('Headers => ${dio.options.headers.toString()}');

      FormData formData = FormData.fromMap({
        'orderId': parameters.orderId,
        'subject': parameters.subject,
        'message': parameters.message,
        if (parameters.attachment != null)
          'attachments': await MultipartFile.fromFile(
            parameters.attachment!.path,
            filename: parameters.attachment!.path.split('/').last,
          ),
      });

      final response = await dio.post(
        ApiConstance.submitComplaintsEndPoint,
        data: formData,
        options: Options(contentType: 'multipart/form-data'),
      );
      return SubmitComplaintResponseModel.fromJson(response.data);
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
