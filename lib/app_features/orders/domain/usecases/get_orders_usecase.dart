import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:pharmacy/app_features/orders/domain/entities/get_orders_entity.dart';
import 'package:pharmacy/app_features/orders/domain/repositories/get_orders_repo_base.dart';

import '../../../../../core/base_usecase/base_usecase.dart';

class GetOrdersUseCase
    extends BaseUseCase<GetOrdersResponseEntity, GetOrdersParameters> {
  final GetOrdersBaseRepository baseRepository;

  GetOrdersUseCase({required this.baseRepository});

  @override
  Future<Either<dynamic, GetOrdersResponseEntity>> call(
    GetOrdersParameters parameters,
  ) async {
    return await baseRepository.call(parameters: parameters);
  }
}

class GetOrdersParameters extends Equatable {
  const GetOrdersParameters();

  @override
  List<Object?> get props => [];
}
