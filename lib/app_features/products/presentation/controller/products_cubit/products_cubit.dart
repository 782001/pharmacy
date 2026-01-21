import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pharmacy/app_features/products/domain/entities/get_category_related_product_entity.dart';
import 'package:pharmacy/app_features/products/domain/entities/get_product_review_entity.dart';
import 'package:pharmacy/app_features/products/domain/entities/get_single_product_entity.dart';
import 'package:pharmacy/app_features/products/domain/entities/search_product_entity.dart';
import 'package:pharmacy/app_features/products/domain/usecases/get_category_related_product_usecase.dart';
import 'package:pharmacy/app_features/products/domain/usecases/get_featured_product_usecase.dart';
import 'package:pharmacy/app_features/products/domain/usecases/get_product_review_usecase.dart';
import 'package:pharmacy/app_features/products/domain/usecases/get_single_product_usecase.dart';
import 'package:pharmacy/app_features/products/domain/usecases/search_product_usecase.dart';
import 'package:pharmacy/app_features/products/presentation/controller/products_cubit/products_states.dart';

class ProductsCubit extends Cubit<ProductsState> {
  final GetCategoryRelatedProductUseCase kGetCategoryRelatedProductUseCase;
  final GetFeaturedProductUseCase kGetFeaturedProductUseCase;
  final GetProductReviewUseCase kGetProductReviewUseCase;
  final GetSingleProductUseCase kGetSingleProductUseCase;
  final SearchProductUseCase kSearchProductUseCase;

  ProductsCubit({
    required this.kGetCategoryRelatedProductUseCase,
    required this.kGetFeaturedProductUseCase,
    required this.kGetProductReviewUseCase,
    required this.kGetSingleProductUseCase,
    required this.kSearchProductUseCase,
  }) : super(ProductsInitialState());

  static ProductsCubit get(context) => BlocProvider.of<ProductsCubit>(context);
  GetCategoryRelatedProductResponseEntity?
  getCategoryRelatedProductResponseEntity;
  void getCategoryRelatedProductMithode({required String productId}) async {
    emit(GetCategoryRelatedProductLoadingState());

    final response = await kGetCategoryRelatedProductUseCase(
      GetCategoryRelatedProductParameters(productId: productId),
    );

    response.fold(
      (failure) {
        debugPrint('Failure: GetCategoryRelatedProductErrorState');
        emit(GetCategoryRelatedProductErrorState());
      },
      (r) {
        getCategoryRelatedProductResponseEntity = r;
        debugPrint('Success: ${r.message}');
        emit(GetCategoryRelatedProductSucssesState(message: r.message!));
      },
    );
  }

  GetProductReviewResponseEntity? getProductReviewResponseEntity;
  void getProductReviewMithode({required String productId}) async {
    emit(GetProductReviewLoadingState());

    final response = await kGetProductReviewUseCase(
      GetProductReviewParameters(productId: productId),
    );

    response.fold(
      (failure) {
        debugPrint('Failure: GetProductReviewErrorState');
        emit(GetProductReviewErrorState());
      },
      (r) {
        getProductReviewResponseEntity = r;
        debugPrint('Success: ${r.message}');
        emit(GetProductReviewSucssesState(message: r.message!));
      },
    );
  }

  GetSingleProductResponseEntity? getSingleProductResponseEntity;
  void getSingleProductMithode({required String productId}) async {
    emit(GetSingleProductLoadingState());

    final response = await kGetSingleProductUseCase(
      GetSingleProductParameters(productId: productId),
    );

    response.fold(
      (failure) {
        debugPrint('Failure: GetSingleProductErrorState');
        emit(GetSingleProductErrorState());
      },
      (r) {
        getSingleProductResponseEntity = r;
        debugPrint('Success: ${r.message}');
        emit(GetSingleProductSucssesState(message: r.message!));
      },
    );
  }

  SearchProductResponseEntity? searchProductResponseEntity;
  void searchProductMithode({required String q}) async {
    emit(SearchProductLoadingState());

    final response = await kSearchProductUseCase(SearchProductParameters(q: q));

    response.fold(
      (failure) {
        debugPrint('Failure: SearchProductErrorState');
        emit(SearchProductErrorState());
      },
      (r) {
        searchProductResponseEntity = r;
        debugPrint('Success: ${r.message}');
        emit(SearchProductSucssesState(message: r.message!));
      },
    );
  }
}
