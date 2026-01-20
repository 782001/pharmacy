import 'package:dartz/dartz.dart';
import 'package:pharmacy/app_features/cart/data/data_sources/get_cart_items_remote_ds.dart';
import 'package:pharmacy/app_features/cart/domain/entities/get_cart_items_entity.dart';
import 'package:pharmacy/app_features/cart/domain/repositories/get_cart_items_repo_base.dart';
import 'package:pharmacy/core/base_usecase/base_usecase.dart';

class GetCartItemsRepository extends GetCartItemsBaseRepository {
  final GetCartItemsBaseRemoteDataSource baseRemoteDataSource;

  GetCartItemsRepository(this.baseRemoteDataSource);

  @override
  Future<Either<dynamic, GetCartItemsResponseEntity>> call({
    required NoParemeters parameters,
  }) async {
    try {
      final response = await baseRemoteDataSource.GetCartItems(
        parameters: parameters,
      );
      return Right(response);
    } catch (e) {
      return Left(e);
    }
  }
}

