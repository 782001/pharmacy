import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:pharmacy/app_features/products/domain/entities/get_product_review_entity.dart';
import 'package:pharmacy/app_features/products/domain/repositories/get_product_review_repo_base.dart';

import '../../../../../core/base_usecase/base_usecase.dart';

class GetProductReviewUseCase
    extends BaseUseCase<GetProductReviewResponseEntity, GetProductReviewParameters> {
  final GetProductReviewBaseRepository baseRepository;

  GetProductReviewUseCase({required this.baseRepository});

  @override
  Future<Either<dynamic, GetProductReviewResponseEntity>> call(
      GetProductReviewParameters parameters) async {
    return await baseRepository.call(parameters: parameters);
  }
}

class GetProductReviewParameters extends Equatable {
  final String productId;

  const GetProductReviewParameters({
    required this.productId,
  });

  @override
  List<Object?> get props => [productId];
}
