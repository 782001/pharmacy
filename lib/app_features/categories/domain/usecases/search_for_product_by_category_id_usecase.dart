import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:pharmacy/app_features/categories/domain/entities/search_for_product_by_category_id_entity.dart';
import 'package:pharmacy/app_features/categories/domain/repositories/search_for_product_by_category_id_repo_base.dart';

import '../../../../../core/base_usecase/base_usecase.dart';

class SearchForProductByCategoryIdUseCase
    extends BaseUseCase<SearchForProductByCategoryIdResponseEntity, SearchForProductByCategoryIdParameters> {
  final SearchForProductByCategoryIdBaseRepository baseRepository;

  SearchForProductByCategoryIdUseCase({required this.baseRepository});

  @override
  Future<Either<dynamic, SearchForProductByCategoryIdResponseEntity>> call(
      SearchForProductByCategoryIdParameters parameters) async {
    return await baseRepository.call(parameters: parameters);
  }
}

class SearchForProductByCategoryIdParameters extends Equatable {
  final String q;
  final String categoryId;

  const SearchForProductByCategoryIdParameters({
    required this.q,
    required this.categoryId,
  });

  @override
  List<Object?> get props => [q, categoryId];
}
