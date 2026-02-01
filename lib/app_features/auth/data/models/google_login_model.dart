
import 'package:pharmacy/app_features/auth/domain/entities/google_login_entity.dart';


class GoogleLoginResponseModel extends GoogleLoginResponseEntity {
  const GoogleLoginResponseModel({
    super.success,
    super.message,
    super.data,
  });

  factory GoogleLoginResponseModel.fromJson(Map<String, dynamic> json) {
    return GoogleLoginResponseModel(
      success: json['success'],
      message: json['message'],
      data: json['data'] != null
          ? GoogleLoginDataModel.fromJson(json['data'])
          : null,
    );
  }
}

class GoogleLoginDataModel extends GoogleLoginDataEntity {
  const GoogleLoginDataModel({
    super.token,
  });

  factory GoogleLoginDataModel.fromJson(Map<String, dynamic> json) {
    return GoogleLoginDataModel(
      token: json['token'],
    );
  }
}