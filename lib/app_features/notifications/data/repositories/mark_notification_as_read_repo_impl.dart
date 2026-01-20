import 'package:dartz/dartz.dart';
import 'package:pharmacy/app_features/notifications/data/data_sources/mark_notification_as_read_remote_ds.dart';
import 'package:pharmacy/app_features/notifications/domain/entities/mark_notification_as_read_entity.dart';
import 'package:pharmacy/app_features/notifications/domain/repositories/mark_notification_as_read_repo_base.dart';
import 'package:pharmacy/app_features/notifications/domain/usecases/mark_notification_as_read_usecase.dart';

class MarkNotificationAsReadRepository extends MarkNotificationAsReadBaseRepository {
  final MarkNotificationAsReadBaseRemoteDataSource baseRemoteDataSource;

  MarkNotificationAsReadRepository(this.baseRemoteDataSource);

  @override
  Future<Either<dynamic, MarkNotificationAsReadResponseEntity>> call({
    required MarkNotificationAsReadParameters parameters,
  }) async {
    try {
      final response = await baseRemoteDataSource.MarkNotificationAsRead(
        parameters: parameters,
      );
      return Right(response);
    } catch (e) {
      return Left(e);
    }
  }
}

