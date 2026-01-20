import 'package:dartz/dartz.dart';
import 'package:dartz/dartz.dart';
import 'package:pharmacy/app_features/notifications/domain/entities/mark_notification_as_read_entity.dart';
import 'package:pharmacy/app_features/notifications/domain/usecases/mark_notification_as_read_usecase.dart';

abstract class MarkNotificationAsReadBaseRepository {
  Future<Either<dynamic, MarkNotificationAsReadResponseEntity>> call({
    required MarkNotificationAsReadParameters parameters,
  });
}

