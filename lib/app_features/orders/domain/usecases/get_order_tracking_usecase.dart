import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:pharmacy/app_features/orders/domain/entities/get_order_tracking_entity.dart';
import 'package:pharmacy/app_features/orders/domain/repositories/get_order_tracking_repo_base.dart';

import '../../../../../core/base_usecase/base_usecase.dart';

class GetOrderTrackingUseCase
    extends BaseUseCase<GetOrderTrackingResponseEntity, GetOrderTrackingParameters> {
  final GetOrderTrackingBaseRepository baseRepository;

  GetOrderTrackingUseCase({required this.baseRepository});

  @override
  Future<Either<dynamic, GetOrderTrackingResponseEntity>> call(
      GetOrderTrackingParameters parameters) async {
    return await baseRepository.call(parameters: parameters);
  }
}

class GetOrderTrackingParameters extends Equatable {
  final String orderId;

  const GetOrderTrackingParameters({
    required this.orderId,
  });

  @override
  List<Object?> get props => [orderId];
}
