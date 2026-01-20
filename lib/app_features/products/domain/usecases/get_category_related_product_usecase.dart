import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:pharmacy/app_features/products/domain/entities/get_category_related_product_entity.dart';
import 'package:pharmacy/app_features/products/domain/repositories/get_category_related_product_repo_base.dart';

import '../../../../../core/base_usecase/base_usecase.dart';

class GetCategoryRelatedProductUseCase
    extends
        BaseUseCase<
          GetCategoryRelatedProductResponseEntity,
          GetCategoryRelatedProductParameters
        > {
  final GetCategoryRelatedProductBaseRepository baseRepository;

  GetCategoryRelatedProductUseCase({required this.baseRepository});

  @override
  Future<Either<dynamic, GetCategoryRelatedProductResponseEntity>> call(
    GetCategoryRelatedProductParameters parameters,
  ) async {
    return await baseRepository.call(parameters: parameters);
  }
}

class GetCategoryRelatedProductParameters extends Equatable {
  final String productId;

  const GetCategoryRelatedProductParameters({required this.productId});

  @override
  List<Object?> get props => [productId];
}
