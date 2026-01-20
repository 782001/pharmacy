import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:pharmacy/app_features/notifications/domain/entities/mark_notification_as_read_entity.dart';
import 'package:pharmacy/app_features/notifications/domain/repositories/mark_notification_as_read_repo_base.dart';

import '../../../../../core/base_usecase/base_usecase.dart';

class MarkNotificationAsReadUseCase
    extends BaseUseCase<MarkNotificationAsReadResponseEntity, MarkNotificationAsReadParameters> {
  final MarkNotificationAsReadBaseRepository baseRepository;

  MarkNotificationAsReadUseCase({required this.baseRepository});

  @override
  Future<Either<dynamic, MarkNotificationAsReadResponseEntity>> call(
      MarkNotificationAsReadParameters parameters) async {
    return await baseRepository.call(parameters: parameters);
  }
}

class MarkNotificationAsReadParameters extends Equatable {
  final String notificationId;

  const MarkNotificationAsReadParameters({
    required this.notificationId,
  });

  @override
  List<Object?> get props => [notificationId];
}
