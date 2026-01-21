import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pharmacy/app_features/cart/domain/entities/add_to_cart_entity.dart';
import 'package:pharmacy/app_features/cart/domain/entities/delete_cart_item_entity.dart';
import 'package:pharmacy/app_features/cart/domain/entities/get_cart_items_entity.dart';
import 'package:pharmacy/app_features/cart/domain/usecases/add_to_cart_usecase.dart';
import 'package:pharmacy/app_features/cart/domain/usecases/delete_cart_item_usecase.dart';
import 'package:pharmacy/app_features/cart/domain/usecases/get_cart_items_usecase.dart';
import 'package:pharmacy/app_features/cart/presentation/controller/cart_cubit/cart_states.dart';
import 'package:pharmacy/core/base_usecase/base_usecase.dart';

class CartCubit extends Cubit<CartState> {
  final AddToCartUseCase kAddToCartUseCase;
  final DeleteCartItemUseCase kDeleteCartItemUseCase;
  final GetCartItemsUseCase kGetCartItemsUseCase;

  CartCubit({
    required this.kAddToCartUseCase,
    required this.kDeleteCartItemUseCase,
    required this.kGetCartItemsUseCase,
  }) : super(CartInitialState());

  static CartCubit get(context) => BlocProvider.of<CartCubit>(context);
AddToCartResponseEntity? addToCartResponseEntity;
  void addToCartMithode({
    required String productId,
    required int quantity,
  }) async {
    emit(AddToCartLoadingState());

    final response = await kAddToCartUseCase(
      AddToCartParameters(productId: productId, quantity: quantity),
    );

    response.fold(
      (failure) {
        debugPrint('Failure: AddToCartErrorState');
        emit(AddToCartErrorState());
      },
      (r) {addToCartResponseEntity = r;
        debugPrint('Success: ${r.message}');
        emit(AddToCartSucssesState(message: r.message!));
      },
    );
  }
DeleteCartItemResponseEntity? deleteCartItemResponseEntity;
  void deleteCartItemMithode({required String productId}) async {
    emit(DeleteCartItemLoadingState());

    final response = await kDeleteCartItemUseCase(
      DeleteCartItemParameters(productId: productId),
    );

    response.fold(
      (failure) {
        debugPrint('Failure: DeleteCartItemErrorState');
        emit(DeleteCartItemErrorState());
      },
      (r) {deleteCartItemResponseEntity = r;
        debugPrint('Success: ${r.message}');
        emit(DeleteCartItemSucssesState(message: r.message!));
      },
    );
  }
GetCartItemsResponseEntity? getCartItemsResponseEntity;
  void getCartItemsMithode() async {
    emit(GetCartItemsLoadingState());

    final response = await kGetCartItemsUseCase(NoParemeters());

    response.fold(
      (failure) {
        debugPrint('Failure: GetCartItemsErrorState');
        emit(GetCartItemsErrorState());
      },
      (r) {getCartItemsResponseEntity = r;
        debugPrint('Success: ${r.message}');
        emit(GetCartItemsSucssesState(message: r.message!));
      },
    );
  }
}
