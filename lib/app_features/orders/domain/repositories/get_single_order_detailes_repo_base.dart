import 'package:dartz/dartz.dart';
import 'package:dartz/dartz.dart';
import 'package:pharmacy/app_features/orders/domain/entities/get_single_order_detailes_entity.dart';
import 'package:pharmacy/app_features/orders/domain/usecases/get_single_order_detailes_usecase.dart';

abstract class GetSingleOrderDetailesBaseRepository {
  Future<Either<dynamic, GetSingleOrderDetailsResponseEntity>> call({
    required GetSingleOrderDetailesParameters parameters,
  });
}

