import 'package:dartz/dartz.dart';
import 'package:pharmacy/app_features/categories/data/data_sources/search_for_product_by_category_id_remote_ds.dart';
import 'package:pharmacy/app_features/categories/domain/entities/search_for_product_by_category_id_entity.dart';
import 'package:pharmacy/app_features/categories/domain/repositories/search_for_product_by_category_id_repo_base.dart';
import 'package:pharmacy/app_features/categories/domain/usecases/search_for_product_by_category_id_usecase.dart';

class SearchForProductByCategoryIdRepository extends SearchForProductByCategoryIdBaseRepository {
  final SearchForProductByCategoryIdBaseRemoteDataSource baseRemoteDataSource;

  SearchForProductByCategoryIdRepository(this.baseRemoteDataSource);

  @override
  Future<Either<dynamic, SearchForProductByCategoryIdResponseEntity>> call({
    required SearchForProductByCategoryIdParameters parameters,
  }) async {
    try {
      final response = await baseRemoteDataSource.SearchForProductByCategoryId(
        parameters: parameters,
      );
      return Right(response);
    } catch (e) {
      return Left(e);
    }
  }
}

