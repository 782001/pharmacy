import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:pharmacy/app_features/notifications/data/models/mark_notification_as_read_model.dart';
import 'package:pharmacy/app_features/notifications/domain/usecases/mark_notification_as_read_usecase.dart';
import 'package:pharmacy/config/services/injection_container.dart';

import '../../../../../core/network/api_constance.dart';

abstract class MarkNotificationAsReadBaseRemoteDataSource {
  Future<MarkNotificationAsReadResponseModel> MarkNotificationAsRead({
    required MarkNotificationAsReadParameters parameters,
  });
}

class MarkNotificationAsReadRemoteDataSource
    extends MarkNotificationAsReadBaseRemoteDataSource {
  final dio = sl<Dio>();

  @override
  Future<MarkNotificationAsReadResponseModel> MarkNotificationAsRead({
    required MarkNotificationAsReadParameters parameters,
  }) async {
    try {
      debugPrint(
        'URL => ${dio.options.baseUrl + ApiConstance.markNotificationAsReadEndPoint}',
      );
      debugPrint('Headers => ${dio.options.headers.toString()}');

      final response = await dio.patch(
        "${ApiConstance.markNotificationAsReadEndPoint}/${parameters.notificationId}/read",
      );
      return MarkNotificationAsReadResponseModel.fromJson(response.data);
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
