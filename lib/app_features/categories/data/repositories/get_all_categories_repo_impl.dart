import 'package:dartz/dartz.dart';
import 'package:pharmacy/app_features/categories/data/data_sources/get_all_categories_remote_ds.dart';
import 'package:pharmacy/app_features/categories/domain/entities/get_all_categories_entity.dart';
import 'package:pharmacy/app_features/categories/domain/repositories/get_all_categories_repo_base.dart';
import 'package:pharmacy/app_features/categories/domain/usecases/get_all_categories_usecase.dart';

class GetAllCategoriesRepository extends GetAllCategoriesBaseRepository {
  final GetAllCategoriesBaseRemoteDataSource baseRemoteDataSource;

  GetAllCategoriesRepository(this.baseRemoteDataSource);

  @override
  Future<Either<dynamic, GetAllCategoriesResponseEntity>> call({
    required GetAllCategoriesParameters parameters,
  }) async {
    try {
      final response = await baseRemoteDataSource.GetAllCategories(
        parameters: parameters,
      );
      return Right(response);
    } catch (e) {
      return Left(e);
    }
  }
}

