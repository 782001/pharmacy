import 'package:dartz/dartz.dart';
import 'package:dartz/dartz.dart';
import 'package:pharmacy/app_features/auth/domain/entities/google_login_entity.dart';
import 'package:pharmacy/app_features/auth/domain/usecases/google_login_usecase.dart';

abstract class GoogleLoginBaseRepository {
  Future<Either<dynamic, GoogleLoginResponseEntity>> call({
    required GoogleLoginParameters parameters,
  });
}

