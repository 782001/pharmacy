import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:pharmacy/app_features/products/domain/entities/get_featured_product_entity.dart';
import 'package:pharmacy/app_features/products/domain/repositories/get_featured_product_repo_base.dart';

import '../../../../../core/base_usecase/base_usecase.dart';

class GetFeaturedProductUseCase
    extends
        BaseUseCase<
          GetFeaturedProductResponseEntity,
          GetFeaturedProductParameters
        > {
  final GetFeaturedProductBaseRepository baseRepository;

  GetFeaturedProductUseCase({required this.baseRepository});

  @override
  Future<Either<dynamic, GetFeaturedProductResponseEntity>> call(
    GetFeaturedProductParameters parameters,
  ) async {
    return await baseRepository.call(parameters: parameters);
  }
}

class GetFeaturedProductParameters extends Equatable {
  const GetFeaturedProductParameters();

  @override
  List<Object?> get props => [];
}
