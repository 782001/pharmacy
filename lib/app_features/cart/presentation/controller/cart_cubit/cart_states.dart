abstract class CartState {}

class CartInitialState extends CartState {}

class AddToCartLoadingState extends CartState {}

class AddToCartErrorState extends CartState {
  AddToCartErrorState();
}

class AddToCartSucssesState extends CartState {
  final String message;

  AddToCartSucssesState({required this.message});
}

class DeleteCartItemLoadingState extends CartState {}

class DeleteCartItemErrorState extends CartState {


  DeleteCartItemErrorState();
}

class DeleteCartItemSucssesState extends CartState {
  final String message;

  DeleteCartItemSucssesState({
    required this.message,
  });
}
class GetCartItemsLoadingState extends CartState {}

class GetCartItemsErrorState extends CartState {


  GetCartItemsErrorState();
}

class GetCartItemsSucssesState extends CartState {
  final String message;

  GetCartItemsSucssesState({
    required this.message,
  });
}
