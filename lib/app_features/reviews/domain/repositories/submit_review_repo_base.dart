import 'package:dartz/dartz.dart';
import 'package:dartz/dartz.dart';
import 'package:pharmacy/app_features/reviews/domain/entities/submit_review_entity.dart';
import 'package:pharmacy/app_features/reviews/domain/usecases/submit_review_usecase.dart';

abstract class SubmitReviewBaseRepository {
  Future<Either<dynamic, SubmitReviewResponseEntity>> call({
    required SubmitReviewParameters parameters,
  });
}

