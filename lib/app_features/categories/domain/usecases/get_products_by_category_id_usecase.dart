import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:pharmacy/app_features/categories/domain/entities/get_products_by_category_id_entity.dart';
import 'package:pharmacy/app_features/categories/domain/repositories/get_products_by_category_id_repo_base.dart';

import '../../../../../core/base_usecase/base_usecase.dart';

class GetProductsByCategoryIdUseCase
    extends
        BaseUseCase<
          GetProductsByCategoryResponseEntity,
          GetProductsByCategoryIdParameters
        > {
  final GetProductsByCategoryIdBaseRepository baseRepository;

  GetProductsByCategoryIdUseCase({required this.baseRepository});

  @override
  Future<Either<dynamic, GetProductsByCategoryResponseEntity>> call(
    GetProductsByCategoryIdParameters parameters,
  ) async {
    return await baseRepository.call(parameters: parameters);
  }
}

class GetProductsByCategoryIdParameters extends Equatable {
  final String categoryId;

  const GetProductsByCategoryIdParameters({required this.categoryId});

  @override
  List<Object?> get props => [categoryId];
}
