import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pharmacy/app_features/orders/domain/entities/create_order_entity.dart';
import 'package:pharmacy/app_features/orders/domain/entities/get_order_tracking_entity.dart';
import 'package:pharmacy/app_features/orders/domain/entities/get_orders_entity.dart';
import 'package:pharmacy/app_features/orders/domain/entities/get_single_order_detailes_entity.dart';
import 'package:pharmacy/app_features/orders/domain/usecases/create_order_usecase.dart';
import 'package:pharmacy/app_features/orders/domain/usecases/get_order_tracking_usecase.dart';
import 'package:pharmacy/app_features/orders/domain/usecases/get_orders_usecase.dart';
import 'package:pharmacy/app_features/orders/domain/usecases/get_single_order_detailes_usecase.dart';
import 'package:pharmacy/app_features/orders/presentation/controller/orders_cubit/orders_states.dart';

class OrdersCubit extends Cubit<OrdersState> {
  final GetSingleOrderDetailesUseCase kGetSingleOrderDetailesUseCase;

  final CreateOrderUseCase kCreateOrderUseCase;
  final GetOrderTrackingUseCase kGetOrderTrackingUseCase;
  final GetOrdersUseCase kGetOrdersUseCase;

  OrdersCubit({
    required this.kCreateOrderUseCase,
    required this.kGetSingleOrderDetailesUseCase,
    required this.kGetOrderTrackingUseCase,
    required this.kGetOrdersUseCase,
  }) : super(OrdersInitialState());

  static OrdersCubit get(context) => BlocProvider.of<OrdersCubit>(context);
  CreateOrderResponseEntity? createOrderResponseEntity;
  void createOrderMithode({
    required String productId,
    required String line1,
    required String line2,
    required String city,
    required String state,
    required String zip,
    required String country,
    required String phone,
    required String couponCode,
    required String notes,
  }) async {
    emit(CreateOrderLoadingState());

    final response = await kCreateOrderUseCase(
      CreateOrderParameters(
        productId: productId,
        line1: line1,
        line2: line2,
        city: city,
        state: state,
        zip: zip,
        country: country,
        phone: phone,
        couponCode: couponCode,
        notes: notes,
      ),
    );

    response.fold(
      (failure) {
        debugPrint('Failure: CreateOrderErrorState');
        emit(CreateOrderErrorState());
      },
      (r) {
        createOrderResponseEntity = r;
        debugPrint('Success: ${r.message}');
        emit(CreateOrderSucssesState(message: r.message!));
      },
    );
  }

  GetOrderTrackingResponseEntity? getOrderTrackingResponseEntity;
  void getOrderTrackingMithode({required String orderId}) async {
    emit(GetOrderTrackingLoadingState());

    final response = await kGetOrderTrackingUseCase(
      GetOrderTrackingParameters(orderId: orderId),
    );

    response.fold(
      (failure) {
        debugPrint('Failure: GetOrderTrackingErrorState');
        emit(GetOrderTrackingErrorState());
      },
      (r) {
        getOrderTrackingResponseEntity = r;
        debugPrint('Success: ${r.message}');
        emit(GetOrderTrackingSucssesState(message: r.message!));
      },
    );
  }

  GetOrdersResponseEntity? getOrdersResponseEntity;
  void getOrdersMithode() async {
    emit(GetOrdersLoadingState());

    final response = await kGetOrdersUseCase(GetOrdersParameters());

    response.fold(
      (failure) {
        debugPrint('Failure: GetOrdersErrorState');
        emit(GetOrdersErrorState());
      },
      (r) {
        getOrdersResponseEntity = r;
        debugPrint('Success: ${r.message}');
        emit(GetOrdersSucssesState(message: r.message!));
      },
    );
  }

  GetSingleOrderDetailsResponseEntity? getSingleOrderDetailsResponseEntity;
  void getSingleOrderDetailesMithode({required String orderId}) async {
    emit(GetSingleOrderDetailesLoadingState());

    final response = await kGetSingleOrderDetailesUseCase(
      GetSingleOrderDetailesParameters(orderId: orderId),
    );

    response.fold(
      (failure) {
        debugPrint('Failure: GetSingleOrderDetailesErrorState');
        emit(GetSingleOrderDetailesErrorState());
      },
      (r) {
        getSingleOrderDetailsResponseEntity = r;
        debugPrint('Success: ${r.message}');
        emit(GetSingleOrderDetailesSucssesState(message: r.message!));
      },
    );
  }
}
