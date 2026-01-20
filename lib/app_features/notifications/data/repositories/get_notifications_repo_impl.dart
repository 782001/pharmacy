import 'package:dartz/dartz.dart';
import 'package:pharmacy/app_features/notifications/data/data_sources/get_notifications_remote_ds.dart';
import 'package:pharmacy/app_features/notifications/domain/entities/get_notifications_entity.dart';
import 'package:pharmacy/app_features/notifications/domain/repositories/get_notifications_repo_base.dart';
import 'package:pharmacy/app_features/notifications/domain/usecases/get_notifications_usecase.dart';

class GetNotificationsRepository extends GetNotificationsBaseRepository {
  final GetNotificationsBaseRemoteDataSource baseRemoteDataSource;

  GetNotificationsRepository(this.baseRemoteDataSource);

  @override
  Future<Either<dynamic, GetNotificationsResponseEntity>> call({
    required GetNotificationsParameters parameters,
  }) async {
    try {
      final response = await baseRemoteDataSource.GetNotifications(
        parameters: parameters,
      );
      return Right(response);
    } catch (e) {
      return Left(e);
    }
  }
}

