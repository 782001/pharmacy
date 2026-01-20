import 'package:dartz/dartz.dart';
import 'package:pharmacy/app_features/orders/data/data_sources/get_single_order_detailes_remote_ds.dart';
import 'package:pharmacy/app_features/orders/domain/entities/get_single_order_detailes_entity.dart';
import 'package:pharmacy/app_features/orders/domain/repositories/get_single_order_detailes_repo_base.dart';
import 'package:pharmacy/app_features/orders/domain/usecases/get_single_order_detailes_usecase.dart';

class GetSingleOrderDetailesRepository extends GetSingleOrderDetailesBaseRepository {
  final GetSingleOrderDetailesBaseRemoteDataSource baseRemoteDataSource;

  GetSingleOrderDetailesRepository(this.baseRemoteDataSource);

  @override
  Future<Either<dynamic, GetSingleOrderDetailsResponseEntity>> call({
    required GetSingleOrderDetailesParameters parameters,
  }) async {
    try {
      final response = await baseRemoteDataSource.GetSingleOrderDetailes(
        parameters: parameters,
      );
      return Right(response);
    } catch (e) {
      return Left(e);
    }
  }
}

