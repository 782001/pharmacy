abstract class OrdersState {}

class OrdersInitialState extends OrdersState {}

class CreateOrderLoadingState extends OrdersState {}

class CreateOrderErrorState extends OrdersState {


  CreateOrderErrorState();
}

class CreateOrderSucssesState extends OrdersState {
  final String message;

  CreateOrderSucssesState({
    required this.message,
  });
}

class GetOrderTrackingLoadingState extends OrdersState {}

class GetOrderTrackingErrorState extends OrdersState {


  GetOrderTrackingErrorState();
}

class GetOrderTrackingSucssesState extends OrdersState {
  final String message;

  GetOrderTrackingSucssesState({
    required this.message,
  });
}

class GetOrdersLoadingState extends OrdersState {}

class GetOrdersErrorState extends OrdersState {


  GetOrdersErrorState();
}

class GetOrdersSucssesState extends OrdersState {
  final String message;

  GetOrdersSucssesState({
    required this.message,
  });
}

class GetSingleOrderDetailesLoadingState extends OrdersState {}

class GetSingleOrderDetailesErrorState extends OrdersState {


  GetSingleOrderDetailesErrorState();
}

class GetSingleOrderDetailesSucssesState extends OrdersState {
  final String message;

  GetSingleOrderDetailesSucssesState({
    required this.message,
  });
}
