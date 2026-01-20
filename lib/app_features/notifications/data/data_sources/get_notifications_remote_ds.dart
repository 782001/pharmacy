import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:pharmacy/app_features/notifications/data/models/get_notifications_model.dart';
import 'package:pharmacy/app_features/notifications/domain/usecases/get_notifications_usecase.dart';
import 'package:pharmacy/config/services/injection_container.dart';

import '../../../../../core/network/api_constance.dart';

abstract class GetNotificationsBaseRemoteDataSource {
  Future<GetNotificationsResponseModel> GetNotifications({
    required GetNotificationsParameters parameters,
  });
}

class GetNotificationsRemoteDataSource
    extends GetNotificationsBaseRemoteDataSource {
  final dio = sl<Dio>();

  @override
  Future<GetNotificationsResponseModel> GetNotifications({
    required GetNotificationsParameters parameters,
  }) async {
    try {
      debugPrint(
        'URL => ${dio.options.baseUrl + ApiConstance.getNotificationsEndPoint}',
      );
      debugPrint('Headers => ${dio.options.headers.toString()}');

      final response = await dio.get(
        ApiConstance.getNotificationsEndPoint,

     
      );
      return GetNotificationsResponseModel.fromJson(response.data);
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
