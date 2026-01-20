import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:pharmacy/app_features/products/domain/entities/get_single_product_entity.dart';
import 'package:pharmacy/app_features/products/domain/repositories/get_single_product_repo_base.dart';

import '../../../../../core/base_usecase/base_usecase.dart';

class GetSingleProductUseCase
    extends BaseUseCase<GetSingleProductResponseEntity, GetSingleProductParameters> {
  final GetSingleProductBaseRepository baseRepository;

  GetSingleProductUseCase({required this.baseRepository});

  @override
  Future<Either<dynamic, GetSingleProductResponseEntity>> call(
      GetSingleProductParameters parameters) async {
    return await baseRepository.call(parameters: parameters);
  }
}

class GetSingleProductParameters extends Equatable {
  final String productId;

  const GetSingleProductParameters({
    required this.productId,
  });

  @override
  List<Object?> get props => [productId];
}
