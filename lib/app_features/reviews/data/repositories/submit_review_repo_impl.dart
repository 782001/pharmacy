import 'package:dartz/dartz.dart';
import 'package:pharmacy/app_features/reviews/data/data_sources/submit_review_remote_ds.dart';
import 'package:pharmacy/app_features/reviews/domain/entities/submit_review_entity.dart';
import 'package:pharmacy/app_features/reviews/domain/repositories/submit_review_repo_base.dart';
import 'package:pharmacy/app_features/reviews/domain/usecases/submit_review_usecase.dart';

class SubmitReviewRepository extends SubmitReviewBaseRepository {
  final SubmitReviewBaseRemoteDataSource baseRemoteDataSource;

  SubmitReviewRepository(this.baseRemoteDataSource);

  @override
  Future<Either<dynamic, SubmitReviewResponseEntity>> call({
    required SubmitReviewParameters parameters,
  }) async {
    try {
      final response = await baseRemoteDataSource.SubmitReview(
        parameters: parameters,
      );
      return Right(response);
    } catch (e) {
      return Left(e);
    }
  }
}

