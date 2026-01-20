import 'package:dartz/dartz.dart';
import 'package:pharmacy/app_features/orders/domain/entities/create_order_entity.dart';
import 'package:pharmacy/app_features/orders/domain/usecases/create_order_usecase.dart';

abstract class CreateOrderBaseRepository {
  Future<Either<dynamic, CreateOrderResponseEntity>> call({
    required CreateOrderParameters parameters,
  });
}
