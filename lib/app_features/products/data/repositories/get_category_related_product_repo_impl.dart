import 'package:dartz/dartz.dart';
import 'package:pharmacy/app_features/products/data/data_sources/get_category_related_product_remote_ds.dart';
import 'package:pharmacy/app_features/products/domain/entities/get_category_related_product_entity.dart';
import 'package:pharmacy/app_features/products/domain/repositories/get_category_related_product_repo_base.dart';
import 'package:pharmacy/app_features/products/domain/usecases/get_category_related_product_usecase.dart';

class GetCategoryRelatedProductRepository
    extends GetCategoryRelatedProductBaseRepository {
  final GetCategoryRelatedProductBaseRemoteDataSource baseRemoteDataSource;

  GetCategoryRelatedProductRepository(this.baseRemoteDataSource);

  @override
  Future<Either<dynamic, GetCategoryRelatedProductResponseEntity>> call({
    required GetCategoryRelatedProductParameters parameters,
  }) async {
    try {
      final response = await baseRemoteDataSource.GetCategoryRelatedProduct(
        parameters: parameters,
      );
      return Right(response);
    } catch (e) {
      return Left(e);
    }
  }
}
