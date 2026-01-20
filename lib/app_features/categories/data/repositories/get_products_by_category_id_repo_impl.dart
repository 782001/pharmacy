import 'package:dartz/dartz.dart';
import 'package:pharmacy/app_features/categories/data/data_sources/get_products_by_category_id_remote_ds.dart';
import 'package:pharmacy/app_features/categories/domain/entities/get_products_by_category_id_entity.dart';
import 'package:pharmacy/app_features/categories/domain/repositories/get_products_by_category_id_repo_base.dart';
import 'package:pharmacy/app_features/categories/domain/usecases/get_products_by_category_id_usecase.dart';

class GetProductsByCategoryIdRepository extends GetProductsByCategoryIdBaseRepository {
  final GetProductsByCategoryIdBaseRemoteDataSource baseRemoteDataSource;

  GetProductsByCategoryIdRepository(this.baseRemoteDataSource);

  @override
  Future<Either<dynamic, GetProductsByCategoryResponseEntity>> call({
    required GetProductsByCategoryIdParameters parameters,
  }) async {
    try {
      final response = await baseRemoteDataSource.GetProductsByCategoryId(
        parameters: parameters,
      );
      return Right(response);
    } catch (e) {
      return Left(e);
    }
  }
}

