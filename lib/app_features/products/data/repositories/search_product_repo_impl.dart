import 'package:dartz/dartz.dart';
import 'package:pharmacy/app_features/products/data/data_sources/search_product_remote_ds.dart';
import 'package:pharmacy/app_features/products/domain/entities/search_product_entity.dart';
import 'package:pharmacy/app_features/products/domain/repositories/search_product_repo_base.dart';
import 'package:pharmacy/app_features/products/domain/usecases/search_product_usecase.dart';

class SearchProductRepository extends SearchProductBaseRepository {
  final SearchProductBaseRemoteDataSource baseRemoteDataSource;

  SearchProductRepository(this.baseRemoteDataSource);

  @override
  Future<Either<dynamic, SearchProductResponseEntity>> call({
    required SearchProductParameters parameters,
  }) async {
    try {
      final response = await baseRemoteDataSource.SearchProduct(
        parameters: parameters,
      );
      return Right(response);
    } catch (e) {
      return Left(e);
    }
  }
}

