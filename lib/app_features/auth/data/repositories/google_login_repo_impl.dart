import 'package:dartz/dartz.dart';
import 'package:pharmacy/app_features/auth/data/data_sources/google_login_remote_ds.dart';
import 'package:pharmacy/app_features/auth/domain/entities/google_login_entity.dart';
import 'package:pharmacy/app_features/auth/domain/repositories/google_login_repo_base.dart';
import 'package:pharmacy/app_features/auth/domain/usecases/google_login_usecase.dart';

class GoogleLoginRepository extends GoogleLoginBaseRepository {
  final GoogleLoginBaseRemoteDataSource baseRemoteDataSource;

  GoogleLoginRepository(this.baseRemoteDataSource);

  @override
  Future<Either<dynamic, GoogleLoginResponseEntity>> call({
    required GoogleLoginParameters parameters,
  }) async {
    try {
      final response = await baseRemoteDataSource.GoogleLogin(
        parameters: parameters,
      );
      return Right(response);
    } catch (e) {
      return Left(e);
    }
  }
}

