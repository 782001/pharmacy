import 'package:dartz/dartz.dart';
import 'package:pharmacy/app_features/reviews/data/data_sources/get_reviews_remote_ds.dart';
import 'package:pharmacy/app_features/reviews/domain/entities/get_reviews_entity.dart';
import 'package:pharmacy/app_features/reviews/domain/repositories/get_reviews_repo_base.dart';
import 'package:pharmacy/app_features/reviews/domain/usecases/get_reviews_usecase.dart';

class GetReviewsRepository extends GetReviewsBaseRepository {
  final GetReviewsBaseRemoteDataSource baseRemoteDataSource;

  GetReviewsRepository(this.baseRemoteDataSource);

  @override
  Future<Either<dynamic, GetReviewsResponseEntity>> call({
    required GetReviewsParameters parameters,
  }) async {
    try {
      final response = await baseRemoteDataSource.GetReviews(
        parameters: parameters,
      );
      return Right(response);
    } catch (e) {
      return Left(e);
    }
  }
}

