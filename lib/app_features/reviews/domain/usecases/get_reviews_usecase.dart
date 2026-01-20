import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:pharmacy/app_features/reviews/domain/entities/get_reviews_entity.dart';
import 'package:pharmacy/app_features/reviews/domain/repositories/get_reviews_repo_base.dart';

import '../../../../../core/base_usecase/base_usecase.dart';

class GetReviewsUseCase
    extends BaseUseCase<GetReviewsResponseEntity, GetReviewsParameters> {
  final GetReviewsBaseRepository baseRepository;

  GetReviewsUseCase({required this.baseRepository});

  @override
  Future<Either<dynamic, GetReviewsResponseEntity>> call(
      GetReviewsParameters parameters) async {
    return await baseRepository.call(parameters: parameters);
  }
}

class GetReviewsParameters extends Equatable {
  

  const GetReviewsParameters();

  @override
  List<Object?> get props => [];
}
