import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:pharmacy/app_features/products/domain/entities/search_product_entity.dart';
import 'package:pharmacy/app_features/products/domain/repositories/search_product_repo_base.dart';

import '../../../../../core/base_usecase/base_usecase.dart';

class SearchProductUseCase
    extends BaseUseCase<SearchProductResponseEntity, SearchProductParameters> {
  final SearchProductBaseRepository baseRepository;

  SearchProductUseCase({required this.baseRepository});

  @override
  Future<Either<dynamic, SearchProductResponseEntity>> call(
      SearchProductParameters parameters) async {
    return await baseRepository.call(parameters: parameters);
  }
}

class SearchProductParameters extends Equatable {
  final String q;

  const SearchProductParameters({
    required this.q,
  });

  @override
  List<Object?> get props => [q];
}
