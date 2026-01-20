import 'package:dartz/dartz.dart';
import 'package:pharmacy/app_features/products/data/data_sources/get_single_product_remote_ds.dart';
import 'package:pharmacy/app_features/products/domain/entities/get_single_product_entity.dart';
import 'package:pharmacy/app_features/products/domain/repositories/get_single_product_repo_base.dart';
import 'package:pharmacy/app_features/products/domain/usecases/get_single_product_usecase.dart';

class GetSingleProductRepository extends GetSingleProductBaseRepository {
  final GetSingleProductBaseRemoteDataSource baseRemoteDataSource;

  GetSingleProductRepository(this.baseRemoteDataSource);

  @override
  Future<Either<dynamic, GetSingleProductResponseEntity>> call({
    required GetSingleProductParameters parameters,
  }) async {
    try {
      final response = await baseRemoteDataSource.GetSingleProduct(
        parameters: parameters,
      );
      return Right(response);
    } catch (e) {
      return Left(e);
    }
  }
}

