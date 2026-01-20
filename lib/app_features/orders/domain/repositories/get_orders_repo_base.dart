import 'package:dartz/dartz.dart';
import 'package:dartz/dartz.dart';
import 'package:pharmacy/app_features/orders/domain/entities/get_orders_entity.dart';
import 'package:pharmacy/app_features/orders/domain/usecases/get_orders_usecase.dart';

abstract class GetOrdersBaseRepository {
  Future<Either<dynamic, GetOrdersResponseEntity>> call({
    required GetOrdersParameters parameters,
  });
}

