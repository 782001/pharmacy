import 'package:dartz/dartz.dart';
import 'package:dartz/dartz.dart';
import 'package:pharmacy/app_features/reviews/domain/entities/get_reviews_entity.dart';
import 'package:pharmacy/app_features/reviews/domain/usecases/get_reviews_usecase.dart';

abstract class GetReviewsBaseRepository {
  Future<Either<dynamic, GetReviewsResponseEntity>> call({
    required GetReviewsParameters parameters,
  });
}

