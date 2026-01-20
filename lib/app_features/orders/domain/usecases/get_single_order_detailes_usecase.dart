import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:pharmacy/app_features/orders/domain/entities/get_single_order_detailes_entity.dart';
import 'package:pharmacy/app_features/orders/domain/repositories/get_single_order_detailes_repo_base.dart';

import '../../../../../core/base_usecase/base_usecase.dart';

class GetSingleOrderDetailesUseCase
    extends BaseUseCase<GetSingleOrderDetailsResponseEntity, GetSingleOrderDetailesParameters> {
  final GetSingleOrderDetailesBaseRepository baseRepository;

  GetSingleOrderDetailesUseCase({required this.baseRepository});

  @override
  Future<Either<dynamic, GetSingleOrderDetailsResponseEntity>> call(
      GetSingleOrderDetailesParameters parameters) async {
    return await baseRepository.call(parameters: parameters);
  }
}

class GetSingleOrderDetailesParameters extends Equatable {
  final String orderId;

  const GetSingleOrderDetailesParameters({
    required this.orderId,
  });

  @override
  List<Object?> get props => [orderId];
}
