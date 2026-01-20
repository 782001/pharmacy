import 'package:dartz/dartz.dart';
import 'package:pharmacy/app_features/products/data/data_sources/get_featured_product_remote_ds.dart';
import 'package:pharmacy/app_features/products/domain/entities/get_featured_product_entity.dart';
import 'package:pharmacy/app_features/products/domain/repositories/get_featured_product_repo_base.dart';
import 'package:pharmacy/app_features/products/domain/usecases/get_featured_product_usecase.dart';

class GetFeaturedProductRepository extends GetFeaturedProductBaseRepository {
  final GetFeaturedProductBaseRemoteDataSource baseRemoteDataSource;

  GetFeaturedProductRepository(this.baseRemoteDataSource);

  @override
  Future<Either<dynamic, GetFeaturedProductResponseEntity>> call({
    required GetFeaturedProductParameters parameters,
  }) async {
    try {
      final response = await baseRemoteDataSource.GetFeaturedProduct(
        parameters: parameters,
      );
      return Right(response);
    } catch (e) {
      return Left(e);
    }
  }
}

