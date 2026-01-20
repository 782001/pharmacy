import 'package:dartz/dartz.dart';
import 'package:pharmacy/app_features/orders/data/data_sources/create_order_remote_ds.dart';
import 'package:pharmacy/app_features/orders/domain/entities/create_order_entity.dart';
import 'package:pharmacy/app_features/orders/domain/repositories/create_order_repo_base.dart';
import 'package:pharmacy/app_features/orders/domain/usecases/create_order_usecase.dart';

class CreateOrderRepository extends CreateOrderBaseRepository {
  final CreateOrderBaseRemoteDataSource baseRemoteDataSource;

  CreateOrderRepository(this.baseRemoteDataSource);

  @override
  Future<Either<dynamic, CreateOrderResponseEntity>> call({
    required CreateOrderParameters parameters,
  }) async {
    try {
      final response = await baseRemoteDataSource.CreateOrder(
        parameters: parameters,
      );
      return Right(response);
    } catch (e) {
      return Left(e);
    }
  }
}

