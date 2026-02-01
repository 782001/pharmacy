import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:pharmacy/app_features/auth/data/data_sources/google_login_remote_ds.dart';
import 'package:pharmacy/app_features/auth/data/repositories/google_login_repo_impl.dart';
import 'package:pharmacy/app_features/auth/domain/repositories/google_login_repo_base.dart';
import 'package:pharmacy/app_features/auth/domain/usecases/google_login_usecase.dart';
import 'package:pharmacy/app_features/auth/presentation/controller/auth_cubit/auth_cubit.dart';
import 'package:pharmacy/app_features/cart/data/data_sources/add_to_cart_remote_ds.dart';
import 'package:pharmacy/app_features/cart/data/data_sources/delete_cart_item_remote_ds.dart';
import 'package:pharmacy/app_features/cart/data/data_sources/get_cart_items_remote_ds.dart';
import 'package:pharmacy/app_features/cart/data/repositories/add_to_cart_repo_impl.dart';
import 'package:pharmacy/app_features/cart/data/repositories/delete_cart_item_repo_impl.dart';
import 'package:pharmacy/app_features/cart/data/repositories/get_cart_items_repo_impl.dart';
import 'package:pharmacy/app_features/cart/domain/repositories/add_to_cart_repo_base.dart';
import 'package:pharmacy/app_features/cart/domain/repositories/delete_cart_item_repo_base.dart';
import 'package:pharmacy/app_features/cart/domain/repositories/get_cart_items_repo_base.dart';
import 'package:pharmacy/app_features/cart/domain/usecases/add_to_cart_usecase.dart';
import 'package:pharmacy/app_features/cart/domain/usecases/delete_cart_item_usecase.dart';
import 'package:pharmacy/app_features/cart/domain/usecases/get_cart_items_usecase.dart';
import 'package:pharmacy/app_features/cart/presentation/controller/cart_cubit/cart_cubit.dart';
import 'package:pharmacy/app_features/categories/data/data_sources/get_all_categories_remote_ds.dart';
import 'package:pharmacy/app_features/categories/data/data_sources/get_products_by_category_id_remote_ds.dart';
import 'package:pharmacy/app_features/categories/data/data_sources/search_for_product_by_category_id_remote_ds.dart';
import 'package:pharmacy/app_features/categories/data/repositories/get_all_categories_repo_impl.dart';
import 'package:pharmacy/app_features/categories/data/repositories/get_products_by_category_id_repo_impl.dart';
import 'package:pharmacy/app_features/categories/data/repositories/search_for_product_by_category_id_repo_impl.dart';
import 'package:pharmacy/app_features/categories/domain/repositories/get_all_categories_repo_base.dart';
import 'package:pharmacy/app_features/categories/domain/repositories/get_products_by_category_id_repo_base.dart';
import 'package:pharmacy/app_features/categories/domain/repositories/search_for_product_by_category_id_repo_base.dart';
import 'package:pharmacy/app_features/categories/domain/usecases/get_all_categories_usecase.dart';
import 'package:pharmacy/app_features/categories/domain/usecases/get_products_by_category_id_usecase.dart';
import 'package:pharmacy/app_features/categories/domain/usecases/search_for_product_by_category_id_usecase.dart';
import 'package:pharmacy/app_features/categories/presentation/controller/categories_cubit/categories_cubit.dart';
import 'package:pharmacy/app_features/complaints/data/data_sources/get_complaints_remote_ds.dart';
import 'package:pharmacy/app_features/complaints/data/data_sources/get_single_complaint_remote_ds.dart';
import 'package:pharmacy/app_features/complaints/data/data_sources/submit_complaints_remote_ds.dart';
import 'package:pharmacy/app_features/complaints/data/repositories/get_complaints_repo_impl.dart';
import 'package:pharmacy/app_features/complaints/data/repositories/get_single_complaint_repo_impl.dart';
import 'package:pharmacy/app_features/complaints/data/repositories/submit_complaints_repo_impl.dart';
import 'package:pharmacy/app_features/complaints/domain/repositories/get_complaints_repo_base.dart';
import 'package:pharmacy/app_features/complaints/domain/repositories/get_single_complaint_repo_base.dart';
import 'package:pharmacy/app_features/complaints/domain/repositories/submit_complaints_repo_base.dart';
import 'package:pharmacy/app_features/complaints/domain/usecases/get_complaints_usecase.dart';
import 'package:pharmacy/app_features/complaints/domain/usecases/get_single_complaint_usecase.dart';
import 'package:pharmacy/app_features/complaints/domain/usecases/submit_complaints_usecase.dart';
import 'package:pharmacy/app_features/complaints/presentation/controller/complaints_cubit/complaints_cubit.dart';
import 'package:pharmacy/app_features/localization/data/datasources/lang_local_data_source.dart';
import 'package:pharmacy/app_features/localization/data/repositories/lang_repository_impl.dart';
import 'package:pharmacy/app_features/localization/domain/repositories/lang_repository.dart';
import 'package:pharmacy/app_features/localization/domain/usecases/change_lang.dart';
import 'package:pharmacy/app_features/localization/domain/usecases/get_saved_lang.dart';
import 'package:pharmacy/app_features/localization/presentation/cubit/locale_cubit.dart';
import 'package:pharmacy/app_features/notifications/data/data_sources/get_notifications_remote_ds.dart';
import 'package:pharmacy/app_features/notifications/data/data_sources/mark_notification_as_read_remote_ds.dart';
import 'package:pharmacy/app_features/notifications/data/repositories/get_notifications_repo_impl.dart';
import 'package:pharmacy/app_features/notifications/data/repositories/mark_notification_as_read_repo_impl.dart';
import 'package:pharmacy/app_features/notifications/domain/repositories/get_notifications_repo_base.dart';
import 'package:pharmacy/app_features/notifications/domain/repositories/mark_notification_as_read_repo_base.dart';
import 'package:pharmacy/app_features/notifications/domain/usecases/get_notifications_usecase.dart';
import 'package:pharmacy/app_features/notifications/domain/usecases/mark_notification_as_read_usecase.dart';
import 'package:pharmacy/app_features/notifications/presentation/controller/notifications_cubit/notifications_cubit.dart';
import 'package:pharmacy/app_features/orders/data/data_sources/create_order_remote_ds.dart';
import 'package:pharmacy/app_features/orders/data/data_sources/get_order_tracking_remote_ds.dart';
import 'package:pharmacy/app_features/orders/data/data_sources/get_orders_remote_ds.dart';
import 'package:pharmacy/app_features/orders/data/data_sources/get_single_order_detailes_remote_ds.dart';
import 'package:pharmacy/app_features/orders/data/repositories/create_order_repo_impl.dart';
import 'package:pharmacy/app_features/orders/data/repositories/get_order_tracking_repo_impl.dart';
import 'package:pharmacy/app_features/orders/data/repositories/get_orders_repo_impl.dart';
import 'package:pharmacy/app_features/orders/data/repositories/get_single_order_detailes_repo_impl.dart';
import 'package:pharmacy/app_features/orders/domain/repositories/create_order_repo_base.dart';
import 'package:pharmacy/app_features/orders/domain/repositories/get_order_tracking_repo_base.dart';
import 'package:pharmacy/app_features/orders/domain/repositories/get_orders_repo_base.dart';
import 'package:pharmacy/app_features/orders/domain/repositories/get_single_order_detailes_repo_base.dart';
import 'package:pharmacy/app_features/orders/domain/usecases/create_order_usecase.dart';
import 'package:pharmacy/app_features/orders/domain/usecases/get_order_tracking_usecase.dart';
import 'package:pharmacy/app_features/orders/domain/usecases/get_orders_usecase.dart';
import 'package:pharmacy/app_features/orders/domain/usecases/get_single_order_detailes_usecase.dart';
import 'package:pharmacy/app_features/orders/presentation/controller/orders_cubit/orders_cubit.dart';
import 'package:pharmacy/app_features/products/data/data_sources/get_category_related_product_remote_ds.dart';
import 'package:pharmacy/app_features/products/data/data_sources/get_featured_product_remote_ds.dart';
import 'package:pharmacy/app_features/products/data/data_sources/get_product_review_remote_ds.dart';
import 'package:pharmacy/app_features/products/data/data_sources/get_single_product_remote_ds.dart';
import 'package:pharmacy/app_features/products/data/data_sources/search_product_remote_ds.dart';
import 'package:pharmacy/app_features/products/data/repositories/get_category_related_product_repo_impl.dart';
import 'package:pharmacy/app_features/products/data/repositories/get_featured_product_repo_impl.dart';
import 'package:pharmacy/app_features/products/data/repositories/get_product_review_repo_impl.dart';
import 'package:pharmacy/app_features/products/data/repositories/get_single_product_repo_impl.dart';
import 'package:pharmacy/app_features/products/data/repositories/search_product_repo_impl.dart';
import 'package:pharmacy/app_features/products/domain/repositories/get_category_related_product_repo_base.dart';
import 'package:pharmacy/app_features/products/domain/repositories/get_featured_product_repo_base.dart';
import 'package:pharmacy/app_features/products/domain/repositories/get_product_review_repo_base.dart';
import 'package:pharmacy/app_features/products/domain/repositories/get_single_product_repo_base.dart';
import 'package:pharmacy/app_features/products/domain/repositories/search_product_repo_base.dart';
import 'package:pharmacy/app_features/products/domain/usecases/get_category_related_product_usecase.dart';
import 'package:pharmacy/app_features/products/domain/usecases/get_featured_product_usecase.dart';
import 'package:pharmacy/app_features/products/domain/usecases/get_product_review_usecase.dart';
import 'package:pharmacy/app_features/products/domain/usecases/get_single_product_usecase.dart';
import 'package:pharmacy/app_features/products/domain/usecases/search_product_usecase.dart';
import 'package:pharmacy/app_features/products/presentation/controller/products_cubit/products_cubit.dart';
import 'package:pharmacy/app_features/reviews/data/data_sources/get_reviews_remote_ds.dart';
import 'package:pharmacy/app_features/reviews/data/data_sources/submit_review_remote_ds.dart';
import 'package:pharmacy/app_features/reviews/data/repositories/get_reviews_repo_impl.dart';
import 'package:pharmacy/app_features/reviews/data/repositories/submit_review_repo_impl.dart';
import 'package:pharmacy/app_features/reviews/domain/repositories/get_reviews_repo_base.dart';
import 'package:pharmacy/app_features/reviews/domain/repositories/submit_review_repo_base.dart';
import 'package:pharmacy/app_features/reviews/domain/usecases/get_reviews_usecase.dart';
import 'package:pharmacy/app_features/reviews/domain/usecases/submit_review_usecase.dart';
import 'package:pharmacy/app_features/reviews/presentation/controller/reviews_cubit/reviews_cubit.dart';
import 'package:pharmacy/app_features/wishlist/data/data_sources/add_to_wishlist_remote_ds.dart';
import 'package:pharmacy/app_features/wishlist/data/data_sources/get_wishlist_items_remote_ds.dart';
import 'package:pharmacy/app_features/wishlist/data/data_sources/remove_from_wishlist_remote_ds.dart';
import 'package:pharmacy/app_features/wishlist/data/repositories/add_to_wishlist_repo_impl.dart';
import 'package:pharmacy/app_features/wishlist/data/repositories/get_wishlist_items_repo_impl.dart';
import 'package:pharmacy/app_features/wishlist/data/repositories/remove_from_wishlist_repo_impl.dart';
import 'package:pharmacy/app_features/wishlist/domain/repositories/add_to_wishlist_repo_base.dart';
import 'package:pharmacy/app_features/wishlist/domain/repositories/get_wishlist_items_repo_base.dart';
import 'package:pharmacy/app_features/wishlist/domain/repositories/remove_from_wishlist_repo_base.dart';
import 'package:pharmacy/app_features/wishlist/domain/usecases/add_to_wishlist_usecase.dart';
import 'package:pharmacy/app_features/wishlist/domain/usecases/get_wishlist_items_usecase.dart';
import 'package:pharmacy/app_features/wishlist/domain/usecases/remove_from_wishlist_usecase.dart';
import 'package:pharmacy/app_features/wishlist/presentation/controller/wishlist_cubit/wishlist_cubit.dart';
import 'package:pharmacy/config/services/navigator_service.dart';
import 'package:pharmacy/core/network/dio_factory.dart';
import 'package:pharmacy/core/storage/cashhelper.dart';
import 'package:pharmacy/screens/main/cubit/app_cubit.dart';
import 'package:shared_preferences/shared_preferences.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // app
  /// -----appCubit------
  sl.registerLazySingleton<AppCubit>(
    () => AppCubit(),
  );

// Auth
  /// -----AuthCubit------
sl.registerFactory<AuthCubit>(() => AuthCubit(
  kGoogleLoginUseCase: sl(),
));
  /// --------useCases----------
sl.registerLazySingleton<GoogleLoginUseCase>(
  () => GoogleLoginUseCase(baseRepository: sl()),
);
  /// --------Repository--------
sl.registerLazySingleton<GoogleLoginBaseRepository>(
  () => GoogleLoginRepository(sl()),
);
  /// --------DataSource--------
sl.registerLazySingleton<GoogleLoginBaseRemoteDataSource>(
  () => GoogleLoginRemoteDataSource(),
);

  // localization
  /// -----localizationCubit------
  sl.registerLazySingleton<LocaleCubit>(
    () => LocaleCubit(getSavedLangUseCase: sl(), changeLangUseCase: sl()),
  );

  /// --------useCases----------
  sl.registerLazySingleton<ChangeLangUseCase>(
    () => ChangeLangUseCase(langRepository: sl()),
  );
  sl.registerLazySingleton<GetSavedLangUseCase>(
    () => GetSavedLangUseCase(langRepository: sl()),
  );

  /// --------Repository--------
  sl.registerLazySingleton<LangRepository>(
    () => LangRepositoryImpl(langLocalDataSource: sl()),
  );

  /// --------DataSource--------
  sl.registerLazySingleton<LangLocalDataSource>(
    () => LangLocalDataSourceImpl(sharedPreferences: sl()),
  );
  // cart
  /// -----CartCubit------
  sl.registerFactory<CartCubit>(
    () => CartCubit(
      kGetCartItemsUseCase: sl(),
      kAddToCartUseCase: sl(),
      kDeleteCartItemUseCase: sl(),
    ),
  );

  /// --------useCases----------
  sl.registerLazySingleton<AddToCartUseCase>(
    () => AddToCartUseCase(baseRepository: sl()),
  );
  sl.registerLazySingleton<DeleteCartItemUseCase>(
    () => DeleteCartItemUseCase(baseRepository: sl()),
  );
  sl.registerLazySingleton<GetCartItemsUseCase>(
    () => GetCartItemsUseCase(baseRepository: sl()),
  );

  /// --------Repository--------
  sl.registerLazySingleton<AddToCartBaseRepository>(
    () => AddToCartRepository(sl()),
  );
  sl.registerLazySingleton<DeleteCartItemBaseRepository>(
    () => DeleteCartItemRepository(sl()),
  );
  sl.registerLazySingleton<GetCartItemsBaseRepository>(
    () => GetCartItemsRepository(sl()),
  );

  /// --------DataSource--------
  sl.registerLazySingleton<AddToCartBaseRemoteDataSource>(
    () => AddToCartRemoteDataSource(),
  );
  sl.registerLazySingleton<DeleteCartItemBaseRemoteDataSource>(
    () => DeleteCartItemRemoteDataSource(),
  );
  sl.registerLazySingleton<GetCartItemsBaseRemoteDataSource>(
    () => GetCartItemsRemoteDataSource(),
  );

  // categories
  /// -----CategoriesCubit------
  sl.registerFactory<CategoriesCubit>(
    () => CategoriesCubit(
      kSearchForProductByCategoryIdUseCase: sl(),
      kGetProductsByCategoryIdUseCase: sl(),
      kGetAllCategoriesUseCase: sl(),
    ),
  );

  /// --------useCases----------
  sl.registerLazySingleton<GetAllCategoriesUseCase>(
    () => GetAllCategoriesUseCase(baseRepository: sl()),
  );
  sl.registerLazySingleton<GetProductsByCategoryIdUseCase>(
    () => GetProductsByCategoryIdUseCase(baseRepository: sl()),
  );
  sl.registerLazySingleton<SearchForProductByCategoryIdUseCase>(
    () => SearchForProductByCategoryIdUseCase(baseRepository: sl()),
  );

  /// --------Repository--------
  sl.registerLazySingleton<SearchForProductByCategoryIdBaseRepository>(
    () => SearchForProductByCategoryIdRepository(sl()),
  );
  sl.registerLazySingleton<GetProductsByCategoryIdBaseRepository>(
    () => GetProductsByCategoryIdRepository(sl()),
  );
  sl.registerLazySingleton<GetAllCategoriesBaseRepository>(
    () => GetAllCategoriesRepository(sl()),
  );

  /// --------DataSource--------
  sl.registerLazySingleton<GetAllCategoriesBaseRemoteDataSource>(
    () => GetAllCategoriesRemoteDataSource(),
  );
  sl.registerLazySingleton<SearchForProductByCategoryIdBaseRemoteDataSource>(
    () => SearchForProductByCategoryIdRemoteDataSource(),
  );
  sl.registerLazySingleton<GetProductsByCategoryIdBaseRemoteDataSource>(
    () => GetProductsByCategoryIdRemoteDataSource(),
  );

  // complaints
  /// -----ComplaintsCubit------
  sl.registerFactory<ComplaintsCubit>(
    () => ComplaintsCubit(
      kSubmitComplaintsUseCase: sl(),
      kGetSingleComplaintUseCase: sl(),
      kGetComplaintsUseCase: sl(),
    ),
  );

  /// --------useCases----------
  sl.registerLazySingleton<GetComplaintsUseCase>(
    () => GetComplaintsUseCase(baseRepository: sl()),
  );
  sl.registerLazySingleton<GetSingleComplaintUseCase>(
    () => GetSingleComplaintUseCase(baseRepository: sl()),
  );
  sl.registerLazySingleton<SubmitComplaintsUseCase>(
    () => SubmitComplaintsUseCase(baseRepository: sl()),
  );

  /// --------Repository--------
  sl.registerLazySingleton<GetComplaintsBaseRepository>(
    () => GetComplaintsRepository(sl()),
  );
  sl.registerLazySingleton<GetSingleComplaintBaseRepository>(
    () => GetSingleComplaintRepository(sl()),
  );
  sl.registerLazySingleton<SubmitComplaintsBaseRepository>(
    () => SubmitComplaintsRepository(sl()),
  );

  /// --------DataSource--------
  sl.registerLazySingleton<GetComplaintsBaseRemoteDataSource>(
    () => GetComplaintsRemoteDataSource(),
  );
  sl.registerLazySingleton<GetSingleComplaintBaseRemoteDataSource>(
    () => GetSingleComplaintRemoteDataSource(),
  );
  sl.registerLazySingleton<SubmitComplaintsBaseRemoteDataSource>(
    () => SubmitComplaintsRemoteDataSource(),
  );

  // notifications
  /// -----NotificationsCubit------
  sl.registerFactory<NotificationsCubit>(
    () => NotificationsCubit(
      kMarkNotificationAsReadUseCase: sl(),
      kGetNotificationsUseCase: sl(),
    ),
  );

  /// --------useCases----------
  sl.registerLazySingleton<GetNotificationsUseCase>(
    () => GetNotificationsUseCase(baseRepository: sl()),
  );
  sl.registerLazySingleton<MarkNotificationAsReadUseCase>(
    () => MarkNotificationAsReadUseCase(baseRepository: sl()),
  );

  /// --------Repository--------
  sl.registerLazySingleton<MarkNotificationAsReadBaseRepository>(
    () => MarkNotificationAsReadRepository(sl()),
  );
  sl.registerLazySingleton<GetNotificationsBaseRepository>(
    () => GetNotificationsRepository(sl()),
  );

  /// --------DataSource--------
  sl.registerLazySingleton<GetNotificationsBaseRemoteDataSource>(
    () => GetNotificationsRemoteDataSource(),
  );
  sl.registerLazySingleton<MarkNotificationAsReadBaseRemoteDataSource>(
    () => MarkNotificationAsReadRemoteDataSource(),
  );
  // orders
  sl.registerFactory<OrdersCubit>(
    () => OrdersCubit(
      kGetSingleOrderDetailesUseCase: sl(),
      kGetOrderTrackingUseCase: sl(),
      kGetOrdersUseCase: sl(),
      kCreateOrderUseCase: sl(),
    ),
  );

  /// --------useCases----------
  sl.registerLazySingleton<CreateOrderUseCase>(
    () => CreateOrderUseCase(baseRepository: sl()),
  );
  sl.registerLazySingleton<GetOrderTrackingUseCase>(
    () => GetOrderTrackingUseCase(baseRepository: sl()),
  );
  sl.registerLazySingleton<GetOrdersUseCase>(
    () => GetOrdersUseCase(baseRepository: sl()),
  );
  sl.registerLazySingleton<GetSingleOrderDetailesUseCase>(
    () => GetSingleOrderDetailesUseCase(baseRepository: sl()),
  );

  /// --------Repository--------
  sl.registerLazySingleton<GetSingleOrderDetailesBaseRepository>(
    () => GetSingleOrderDetailesRepository(sl()),
  );
  sl.registerLazySingleton<GetOrdersBaseRepository>(
    () => GetOrdersRepository(sl()),
  );
  sl.registerLazySingleton<GetOrderTrackingBaseRepository>(
    () => GetOrderTrackingRepository(sl()),
  );
  sl.registerLazySingleton<CreateOrderBaseRepository>(
    () => CreateOrderRepository(sl()),
  );

  /// --------DataSource--------
  sl.registerLazySingleton<CreateOrderBaseRemoteDataSource>(
    () => CreateOrderRemoteDataSource(),
  );
  sl.registerLazySingleton<GetOrderTrackingBaseRemoteDataSource>(
    () => GetOrderTrackingRemoteDataSource(),
  );
  sl.registerLazySingleton<GetOrdersBaseRemoteDataSource>(
    () => GetOrdersRemoteDataSource(),
  );
  sl.registerLazySingleton<GetSingleOrderDetailesBaseRemoteDataSource>(
    () => GetSingleOrderDetailesRemoteDataSource(),
  );
  // products
  /// -----ProductsCubit------
  sl.registerFactory<ProductsCubit>(
    () => ProductsCubit(
      kSearchProductUseCase: sl(),
      kGetSingleProductUseCase: sl(),
      kGetProductReviewUseCase: sl(),
      kGetFeaturedProductUseCase: sl(),
      kGetCategoryRelatedProductUseCase: sl(),
    ),
  );

  /// --------useCases----------
  sl.registerLazySingleton<GetCategoryRelatedProductUseCase>(
    () => GetCategoryRelatedProductUseCase(baseRepository: sl()),
  );
  sl.registerLazySingleton<GetFeaturedProductUseCase>(
    () => GetFeaturedProductUseCase(baseRepository: sl()),
  );
  sl.registerLazySingleton<GetProductReviewUseCase>(
    () => GetProductReviewUseCase(baseRepository: sl()),
  );
  sl.registerLazySingleton<GetSingleProductUseCase>(
    () => GetSingleProductUseCase(baseRepository: sl()),
  );
  sl.registerLazySingleton<SearchProductUseCase>(
    () => SearchProductUseCase(baseRepository: sl()),
  );

  /// --------Repository--------
  sl.registerLazySingleton<SearchProductBaseRepository>(
    () => SearchProductRepository(sl()),
  );
  sl.registerLazySingleton<GetSingleProductBaseRepository>(
    () => GetSingleProductRepository(sl()),
  );
  sl.registerLazySingleton<GetProductReviewBaseRepository>(
    () => GetProductReviewRepository(sl()),
  );
  sl.registerLazySingleton<GetFeaturedProductBaseRepository>(
    () => GetFeaturedProductRepository(sl()),
  );
  sl.registerLazySingleton<GetCategoryRelatedProductBaseRepository>(
    () => GetCategoryRelatedProductRepository(sl()),
  );

  /// --------DataSource--------
  sl.registerLazySingleton<GetCategoryRelatedProductBaseRemoteDataSource>(
    () => GetCategoryRelatedProductRemoteDataSource(),
  );
  sl.registerLazySingleton<GetFeaturedProductBaseRemoteDataSource>(
    () => GetFeaturedProductRemoteDataSource(),
  );
  sl.registerLazySingleton<GetProductReviewBaseRemoteDataSource>(
    () => GetProductReviewRemoteDataSource(),
  );
  sl.registerLazySingleton<GetSingleProductBaseRemoteDataSource>(
    () => GetSingleProductRemoteDataSource(),
  );
  sl.registerLazySingleton<SearchProductBaseRemoteDataSource>(
    () => SearchProductRemoteDataSource(),
  );

  // reviews
  /// -----ReviewsCubit------
  sl.registerFactory<ReviewsCubit>(
    () => ReviewsCubit(kSubmitReviewUseCase: sl(), kGetReviewsUseCase: sl()),
  );

  /// --------useCases----------
  sl.registerLazySingleton<GetReviewsUseCase>(
    () => GetReviewsUseCase(baseRepository: sl()),
  );
  sl.registerLazySingleton<SubmitReviewUseCase>(
    () => SubmitReviewUseCase(baseRepository: sl()),
  );

  /// --------Repository--------
  sl.registerLazySingleton<GetReviewsBaseRepository>(
    () => GetReviewsRepository(sl()),
  );
  sl.registerLazySingleton<SubmitReviewBaseRepository>(
    () => SubmitReviewRepository(sl()),
  );

  /// --------DataSource--------
  sl.registerLazySingleton<GetReviewsBaseRemoteDataSource>(
    () => GetReviewsRemoteDataSource(),
  );
  sl.registerLazySingleton<SubmitReviewBaseRemoteDataSource>(
    () => SubmitReviewRemoteDataSource(),
  );
  // wishlist
  /// -----WishlistCubit------
  sl.registerFactory<WishlistCubit>(
    () => WishlistCubit(   kRemoveFromWishlistUseCase: sl(),
 kGetWishlistItemsUseCase: sl(),
kAddToWishlistUseCase: sl()),
  );

  /// --------useCases----------
  sl.registerLazySingleton<AddToWishlistUseCase>(
    () => AddToWishlistUseCase(baseRepository: sl()),
  );
  sl.registerLazySingleton<GetWishlistItemsUseCase>(
    () => GetWishlistItemsUseCase(baseRepository: sl()),
  );
  sl.registerLazySingleton<RemoveFromWishlistUseCase>(
    () => RemoveFromWishlistUseCase(baseRepository: sl()),
  );

  /// --------Repository--------
  sl.registerLazySingleton<AddToWishlistBaseRepository>(
    () => AddToWishlistRepository(sl()),
  );
  sl.registerLazySingleton<GetWishlistItemsBaseRepository>(
    () => GetWishlistItemsRepository(sl()),
  );
  sl.registerLazySingleton<RemoveFromWishlistBaseRepository>(
    () => RemoveFromWishlistRepository(sl()),
  );

  /// --------DataSource--------
  sl.registerLazySingleton<AddToWishlistBaseRemoteDataSource>(
    () => AddToWishlistRemoteDataSource(),
  );
  sl.registerLazySingleton<GetWishlistItemsBaseRemoteDataSource>(
    () => GetWishlistItemsRemoteDataSource(),
  );
  sl.registerLazySingleton<RemoveFromWishlistBaseRemoteDataSource>(
    () => RemoveFromWishlistRemoteDataSource(),
  );
  //! Core

  /// --------------------------
  /// External
  /// --------------------------
  final sharedPrefs = await SharedPreferences.getInstance();
  sl.registerLazySingleton<SharedPreferences>(() => sharedPrefs);
  sl.registerLazySingleton<CashHelper>(
    () => CashHelper(sl<SharedPreferences>()),
  );

  /// --------------------------
  /// Local Storage
  /// --------------------------

  /// --------------------------
  /// Network (Dio)
  /// --------------------------
  sl.registerLazySingleton<Dio>(() => DioFactory(sl()).createDio());

  // Register NavigatorService as singleton
  sl.registerLazySingleton<NavigatorService>(() => NavigatorService());
}

// void injectFCMToken(String? fcmToken) {
//   if (sl.isRegistered(instance: fcmToken, instanceName: 'fcmToken')) {
//     sl.unregister(instanceName: 'fcmToken');
//   }
//   sl.registerLazySingleton<String>(() => fcmToken ?? '', instanceName: 'fcmToken');
// }
void injectFCMToken(String? fcmToken) {
  if (sl.isRegistered<String>(instanceName: 'fcmToken')) {
    sl.unregister<String>(instanceName: 'fcmToken');
  }
  sl.registerLazySingleton<String>(
    () => fcmToken ?? '',
    instanceName: 'fcmToken',
  );
}

String get awadiFcmToken => sl<String>(instanceName: 'fcmToken');
