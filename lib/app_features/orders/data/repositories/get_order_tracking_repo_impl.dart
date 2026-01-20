import 'package:dartz/dartz.dart';
import 'package:pharmacy/app_features/orders/data/data_sources/get_order_tracking_remote_ds.dart';
import 'package:pharmacy/app_features/orders/domain/entities/get_order_tracking_entity.dart';
import 'package:pharmacy/app_features/orders/domain/repositories/get_order_tracking_repo_base.dart';
import 'package:pharmacy/app_features/orders/domain/usecases/get_order_tracking_usecase.dart';

class GetOrderTrackingRepository extends GetOrderTrackingBaseRepository {
  final GetOrderTrackingBaseRemoteDataSource baseRemoteDataSource;

  GetOrderTrackingRepository(this.baseRemoteDataSource);

  @override
  Future<Either<dynamic, GetOrderTrackingResponseEntity>> call({
    required GetOrderTrackingParameters parameters,
  }) async {
    try {
      final response = await baseRemoteDataSource.GetOrderTracking(
        parameters: parameters,
      );
      return Right(response);
    } catch (e) {
      return Left(e);
    }
  }
}

