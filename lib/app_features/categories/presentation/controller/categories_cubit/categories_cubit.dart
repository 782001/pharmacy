import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pharmacy/app_features/categories/domain/entities/get_all_categories_entity.dart';
import 'package:pharmacy/app_features/categories/domain/entities/get_products_by_category_id_entity.dart';
import 'package:pharmacy/app_features/categories/domain/entities/search_for_product_by_category_id_entity.dart';
import 'package:pharmacy/app_features/categories/domain/usecases/get_all_categories_usecase.dart';
import 'package:pharmacy/app_features/categories/domain/usecases/get_products_by_category_id_usecase.dart';
import 'package:pharmacy/app_features/categories/domain/usecases/search_for_product_by_category_id_usecase.dart';
import 'package:pharmacy/app_features/categories/presentation/controller/categories_cubit/categories_states.dart';

class CategoriesCubit extends Cubit<CategoriesState> {
  final GetAllCategoriesUseCase kGetAllCategoriesUseCase;
  final GetProductsByCategoryIdUseCase kGetProductsByCategoryIdUseCase;
  final SearchForProductByCategoryIdUseCase
  kSearchForProductByCategoryIdUseCase;

  CategoriesCubit({
    required this.kGetAllCategoriesUseCase,
    required this.kGetProductsByCategoryIdUseCase,
    required this.kSearchForProductByCategoryIdUseCase,
  }) : super(CategoriesInitialState());

  static CategoriesCubit get(context) =>
      BlocProvider.of<CategoriesCubit>(context);
  GetAllCategoriesResponseEntity? getAllCategoriesResponseEntity;
  void getAllCategoriesMithode() async {
    emit(GetAllCategoriesLoadingState());

    final response = await kGetAllCategoriesUseCase(
      GetAllCategoriesParameters(),
    );

    response.fold(
      (failure) {
        debugPrint('Failure: GetAllCategoriesErrorState');
        emit(GetAllCategoriesErrorState());
      },
      (r) {
        getAllCategoriesResponseEntity = r;
        debugPrint('Success: ${r.message}');
        emit(GetAllCategoriesSucssesState(message: r.message!));
      },
    );
  }

  GetProductsByCategoryResponseEntity? getProductsByCategoryResponseEntity;
  void getProductsByCategoryIdMithode({required String categoryId}) async {
    emit(GetProductsByCategoryIdLoadingState());

    final response = await kGetProductsByCategoryIdUseCase(
      GetProductsByCategoryIdParameters(categoryId: categoryId),
    );

    response.fold(
      (failure) {
        debugPrint('Failure: GetProductsByCategoryIdErrorState');
        emit(GetProductsByCategoryIdErrorState());
      },
      (r) {
        getProductsByCategoryResponseEntity = r;
        debugPrint('Success: ${r.message}');
        emit(GetProductsByCategoryIdSucssesState(message: r.message!));
      },
    );
  }

  SearchForProductByCategoryIdResponseEntity?
  searchForProductByCategoryIdResponseEntity;
  void searchForProductByCategoryIdMithode({
    required String q,
    required String categoryId,
  }) async {
    emit(SearchForProductByCategoryIdLoadingState());

    final response = await kSearchForProductByCategoryIdUseCase(
      SearchForProductByCategoryIdParameters(q: q, categoryId: categoryId),
    );

    response.fold(
      (failure) {
        debugPrint('Failure: SearchForProductByCategoryIdErrorState');
        emit(SearchForProductByCategoryIdErrorState());
      },
      (r) {
        searchForProductByCategoryIdResponseEntity = r;
        debugPrint('Success: ${r.message}');
        emit(SearchForProductByCategoryIdSucssesState(message: r.message!));
      },
    );
  }
}
