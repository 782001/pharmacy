import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:pharmacy/app_features/notifications/domain/entities/get_notifications_entity.dart';
import 'package:pharmacy/app_features/notifications/domain/repositories/get_notifications_repo_base.dart';

import '../../../../../core/base_usecase/base_usecase.dart';

class GetNotificationsUseCase
    extends
        BaseUseCase<
          GetNotificationsResponseEntity,
          GetNotificationsParameters
        > {
  final GetNotificationsBaseRepository baseRepository;

  GetNotificationsUseCase({required this.baseRepository});

  @override
  Future<Either<dynamic, GetNotificationsResponseEntity>> call(
    GetNotificationsParameters parameters,
  ) async {
    return await baseRepository.call(parameters: parameters);
  }
}

class GetNotificationsParameters extends Equatable {
  const GetNotificationsParameters();

  @override
  List<Object?> get props => [];
}
