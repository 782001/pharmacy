import 'package:dartz/dartz.dart';
import 'package:pharmacy/app_features/orders/data/data_sources/get_orders_remote_ds.dart';
import 'package:pharmacy/app_features/orders/domain/entities/get_orders_entity.dart';
import 'package:pharmacy/app_features/orders/domain/repositories/get_orders_repo_base.dart';
import 'package:pharmacy/app_features/orders/domain/usecases/get_orders_usecase.dart';

class GetOrdersRepository extends GetOrdersBaseRepository {
  final GetOrdersBaseRemoteDataSource baseRemoteDataSource;

  GetOrdersRepository(this.baseRemoteDataSource);

  @override
  Future<Either<dynamic, GetOrdersResponseEntity>> call({
    required GetOrdersParameters parameters,
  }) async {
    try {
      final response = await baseRemoteDataSource.GetOrders(
        parameters: parameters,
      );
      return Right(response);
    } catch (e) {
      return Left(e);
    }
  }
}

