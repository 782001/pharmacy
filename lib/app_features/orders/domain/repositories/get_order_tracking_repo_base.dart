import 'package:dartz/dartz.dart';
import 'package:dartz/dartz.dart';
import 'package:pharmacy/app_features/orders/domain/entities/get_order_tracking_entity.dart';
import 'package:pharmacy/app_features/orders/domain/usecases/get_order_tracking_usecase.dart';

abstract class GetOrderTrackingBaseRepository {
  Future<Either<dynamic, GetOrderTrackingResponseEntity>> call({
    required GetOrderTrackingParameters parameters,
  });
}

