import 'package:dartz/dartz.dart';
import 'package:dartz/dartz.dart';
import 'package:pharmacy/app_features/notifications/domain/entities/get_notifications_entity.dart';
import 'package:pharmacy/app_features/notifications/domain/usecases/get_notifications_usecase.dart';

abstract class GetNotificationsBaseRepository {
  Future<Either<dynamic, GetNotificationsResponseEntity>> call({
    required GetNotificationsParameters parameters,
  });
}

