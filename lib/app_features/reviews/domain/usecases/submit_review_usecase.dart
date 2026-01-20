import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:pharmacy/app_features/reviews/domain/entities/submit_review_entity.dart';
import 'package:pharmacy/app_features/reviews/domain/repositories/submit_review_repo_base.dart';

import '../../../../../core/base_usecase/base_usecase.dart';

class SubmitReviewUseCase
    extends BaseUseCase<SubmitReviewResponseEntity, SubmitReviewParameters> {
  final SubmitReviewBaseRepository baseRepository;

  SubmitReviewUseCase({required this.baseRepository});

  @override
  Future<Either<dynamic, SubmitReviewResponseEntity>> call(
      SubmitReviewParameters parameters) async {
    return await baseRepository.call(parameters: parameters);
  }
}

class SubmitReviewParameters extends Equatable {
  final String productId;
  final int rating;
  final String title;
  final String body;

  const SubmitReviewParameters({
    required this.productId,
    required this.rating,
    required this.title,
    required this.body,
  });

  @override
  List<Object?> get props => [productId, rating, title, body];
}
