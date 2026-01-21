abstract class ProductsState {}

class ProductsInitialState extends ProductsState {}

class GetCategoryRelatedProductLoadingState extends ProductsState {}

class GetCategoryRelatedProductErrorState extends ProductsState {


  GetCategoryRelatedProductErrorState();
}

class GetCategoryRelatedProductSucssesState extends ProductsState {
  final String message;

  GetCategoryRelatedProductSucssesState({
    required this.message,
  });
}

class GetFeaturedProductLoadingState extends ProductsState {}

class GetFeaturedProductErrorState extends ProductsState {


  GetFeaturedProductErrorState();
}

class GetFeaturedProductSucssesState extends ProductsState {
  final String message;

  GetFeaturedProductSucssesState({
    required this.message,
  });
}
class GetProductReviewLoadingState extends ProductsState {}

class GetProductReviewErrorState extends ProductsState {


  GetProductReviewErrorState();
}

class GetProductReviewSucssesState extends ProductsState {
  final String message;

  GetProductReviewSucssesState({
    required this.message,
  });
}

class GetSingleProductLoadingState extends ProductsState {}

class GetSingleProductErrorState extends ProductsState {


  GetSingleProductErrorState();
}

class GetSingleProductSucssesState extends ProductsState {
  final String message;

  GetSingleProductSucssesState({
    required this.message,
  });
}
class SearchProductLoadingState extends ProductsState {}

class SearchProductErrorState extends ProductsState {


  SearchProductErrorState();
}

class SearchProductSucssesState extends ProductsState {
  final String message;

  SearchProductSucssesState({
    required this.message,
  });
}
