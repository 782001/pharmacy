import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pharmacy/app_features/reviews/domain/entities/get_reviews_entity.dart';
import 'package:pharmacy/app_features/reviews/domain/entities/submit_review_entity.dart';
import 'package:pharmacy/app_features/reviews/domain/usecases/get_reviews_usecase.dart';
import 'package:pharmacy/app_features/reviews/domain/usecases/submit_review_usecase.dart';
import 'package:pharmacy/app_features/reviews/presentation/controller/reviews_cubit/reviews_states.dart';

class ReviewsCubit extends Cubit<ReviewsState> {
  final GetReviewsUseCase kGetReviewsUseCase;
  final SubmitReviewUseCase kSubmitReviewUseCase;

  ReviewsCubit({required this.kGetReviewsUseCase, required this.kSubmitReviewUseCase})
    : super(ReviewsInitialState());

  static ReviewsCubit get(context) => BlocProvider.of<ReviewsCubit>(context);
  GetReviewsResponseEntity? getReviewsResponseEntity;
  void getReviewsMithode() async {
    emit(GetReviewsLoadingState());

    final response = await kGetReviewsUseCase(GetReviewsParameters());

    response.fold(
      (failure) {
        debugPrint('Failure: GetReviewsErrorState');
        emit(GetReviewsErrorState());
      },
      (r) {
        getReviewsResponseEntity = r;
        debugPrint('Success: ${r.message}');
        emit(GetReviewsSucssesState(message: r.message!));
      },
    );
  }

SubmitReviewResponseEntity? submitReviewResponseEntity;
  void submitReviewMithode({
    required String productId,
    required int rating,
    required String title,
    required String body,

  }) async {
    emit(SubmitReviewLoadingState());

    final response = await kSubmitReviewUseCase(
      SubmitReviewParameters(
        productId: productId,
        rating: rating,
        title: title,
        body: body,

      ),
    );

    response.fold(
      (failure) {
        debugPrint('Failure: SubmitReviewErrorState');
        emit(
          SubmitReviewErrorState(
       ),
        );
      },
      (r) {submitReviewResponseEntity=r;
        debugPrint('Success: ${r.message}');
        emit(
          SubmitReviewSucssesState(
            message: r.message!,
          ),
        );
      },
    );
  }
}

