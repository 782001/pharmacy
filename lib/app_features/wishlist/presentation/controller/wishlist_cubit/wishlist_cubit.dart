import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pharmacy/app_features/wishlist/domain/entities/add_to_wishlist_entity.dart';
import 'package:pharmacy/app_features/wishlist/domain/entities/get_wishlist_items_entity.dart';
import 'package:pharmacy/app_features/wishlist/domain/entities/remove_from_wishlist_entity.dart';
import 'package:pharmacy/app_features/wishlist/domain/usecases/add_to_wishlist_usecase.dart';
import 'package:pharmacy/app_features/wishlist/domain/usecases/get_wishlist_items_usecase.dart';
import 'package:pharmacy/app_features/wishlist/domain/usecases/remove_from_wishlist_usecase.dart';
import 'package:pharmacy/app_features/wishlist/presentation/controller/wishlist_cubit/wishlist_states.dart';
import 'package:pharmacy/core/base_usecase/base_usecase.dart';

class WishlistCubit extends Cubit<WishlistState> {
  final AddToWishlistUseCase kAddToWishlistUseCase;
  final GetWishlistItemsUseCase kGetWishlistItemsUseCase;
  final RemoveFromWishlistUseCase kRemoveFromWishlistUseCase;

  WishlistCubit({
    required this.kAddToWishlistUseCase,
    required this.kGetWishlistItemsUseCase,
    required this.kRemoveFromWishlistUseCase,
  }) : super(WishlistInitialState());

  static WishlistCubit get(context) => BlocProvider.of<WishlistCubit>(context);
  AddToWishlistResponseEntity? addToWishlistResponseEntity;
  void addToWishlistMithode({required String productId}) async {
    emit(AddToWishlistLoadingState());

    final response = await kAddToWishlistUseCase(
      AddToWishlistParameters(productId: productId),
    );

    response.fold(
      (failure) {
        debugPrint('Failure: AddToWishlistErrorState');
        emit(AddToWishlistErrorState());
      },
      (r) {
        addToWishlistResponseEntity = r;
        debugPrint('Success: ${r.message}');
        emit(AddToWishlistSucssesState(message: r.message!));
      },
    );
  }

  GetWishlistItemsResponseEntity? getWishlistItemsResponseEntity;
  void getWishlistItemsMithode() async {
    emit(GetWishlistItemsLoadingState());

    final response = await kGetWishlistItemsUseCase(NoParemeters());

    response.fold(
      (failure) {
        debugPrint('Failure: GetWishlistItemsErrorState');
        emit(GetWishlistItemsErrorState());
      },
      (r) {
        getWishlistItemsResponseEntity = r;
        debugPrint('Success: ${r.message}');
        emit(GetWishlistItemsSucssesState(message: r.message!));
      },
    );
  }

  RemoveFromWishlistResponseEntity? removeFromWishlistResponseEntity;
  void removeFromWishlistMithode({required String productId}) async {
    emit(RemoveFromWishlistLoadingState());

    final response = await kRemoveFromWishlistUseCase(
      RemoveFromWishlistParameters(productId: productId),
    );

    response.fold(
      (failure) {
        debugPrint('Failure: RemoveFromWishlistErrorState');
        emit(RemoveFromWishlistErrorState());
      },
      (r) {
        removeFromWishlistResponseEntity = r;
        debugPrint('Success: ${r.message}');
        emit(RemoveFromWishlistSucssesState(message: r.message!));
      },
    );
  }
}
