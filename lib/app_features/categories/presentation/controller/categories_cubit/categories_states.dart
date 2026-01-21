abstract class CategoriesState {}

class CategoriesInitialState extends CategoriesState {}

class GetAllCategoriesLoadingState extends CategoriesState {}

class GetAllCategoriesErrorState extends CategoriesState {


  GetAllCategoriesErrorState();
}

class GetAllCategoriesSucssesState extends CategoriesState {
  final String message;

  GetAllCategoriesSucssesState({
    required this.message,
  });
}

class GetProductsByCategoryIdLoadingState extends CategoriesState {}

class GetProductsByCategoryIdErrorState extends CategoriesState {


  GetProductsByCategoryIdErrorState();
}

class GetProductsByCategoryIdSucssesState extends CategoriesState {
  final String message;

  GetProductsByCategoryIdSucssesState({
    required this.message,
  });
}

class SearchForProductByCategoryIdLoadingState extends CategoriesState {}

class SearchForProductByCategoryIdErrorState extends CategoriesState {


  SearchForProductByCategoryIdErrorState();
}

class SearchForProductByCategoryIdSucssesState extends CategoriesState {
  final String message;

  SearchForProductByCategoryIdSucssesState({
    required this.message,
  });
}
