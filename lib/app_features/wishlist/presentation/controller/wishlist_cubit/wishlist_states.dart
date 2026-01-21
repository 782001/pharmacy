abstract class WishlistState {}

class WishlistInitialState extends WishlistState {}

class AddToWishlistLoadingState extends WishlistState {}

class AddToWishlistErrorState extends WishlistState {


  AddToWishlistErrorState();
}

class AddToWishlistSucssesState extends WishlistState {
  final String message;

  AddToWishlistSucssesState({
    required this.message,
  });
}

class GetWishlistItemsLoadingState extends WishlistState {}

class GetWishlistItemsErrorState extends WishlistState {


  GetWishlistItemsErrorState();
}

class GetWishlistItemsSucssesState extends WishlistState {
  final String message;

  GetWishlistItemsSucssesState({
    required this.message,
  });
}

class RemoveFromWishlistLoadingState extends WishlistState {}

class RemoveFromWishlistErrorState extends WishlistState {


  RemoveFromWishlistErrorState();
}

class RemoveFromWishlistSucssesState extends WishlistState {
  final String message;

  RemoveFromWishlistSucssesState({
    required this.message,
  });
}
