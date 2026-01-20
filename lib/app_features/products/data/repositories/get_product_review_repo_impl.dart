import 'package:dartz/dartz.dart';
import 'package:pharmacy/app_features/products/data/data_sources/get_product_review_remote_ds.dart';
import 'package:pharmacy/app_features/products/domain/entities/get_product_review_entity.dart';
import 'package:pharmacy/app_features/products/domain/repositories/get_product_review_repo_base.dart';
import 'package:pharmacy/app_features/products/domain/usecases/get_product_review_usecase.dart';

class GetProductReviewRepository extends GetProductReviewBaseRepository {
  final GetProductReviewBaseRemoteDataSource baseRemoteDataSource;

  GetProductReviewRepository(this.baseRemoteDataSource);

  @override
  Future<Either<dynamic, GetProductReviewResponseEntity>> call({
    required GetProductReviewParameters parameters,
  }) async {
    try {
      final response = await baseRemoteDataSource.GetProductReview(
        parameters: parameters,
      );
      return Right(response);
    } catch (e) {
      return Left(e);
    }
  }
}

