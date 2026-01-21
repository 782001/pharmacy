abstract class ReviewsState {}

class ReviewsInitialState extends ReviewsState {}

class GetReviewsLoadingState extends ReviewsState {}

class GetReviewsErrorState extends ReviewsState {


  GetReviewsErrorState();
}

class GetReviewsSucssesState extends ReviewsState {
  final String message;

  GetReviewsSucssesState({
    required this.message,
  });
}

class SubmitReviewLoadingState extends ReviewsState {}

class SubmitReviewErrorState extends ReviewsState {


  SubmitReviewErrorState();
}

class SubmitReviewSucssesState extends ReviewsState {
  final String message;

  SubmitReviewSucssesState({
    required this.message,
  });
}
