class GoogleLoginResponseEntity {
  final bool? success;
  final String? message;
  final GoogleLoginDataEntity? data;

  const GoogleLoginResponseEntity({
    this.success,
    this.message,
    this.data,
  });
}

class GoogleLoginDataEntity {
  final String? token;

  const GoogleLoginDataEntity({
    this.token,
  });
}