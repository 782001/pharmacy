import 'package:dartz/dartz.dart';
import 'package:pharmacy/app_features/cart/data/data_sources/add_to_cart_remote_ds.dart';
import 'package:pharmacy/app_features/cart/domain/entities/add_to_cart_entity.dart';
import 'package:pharmacy/app_features/cart/domain/repositories/add_to_cart_repo_base.dart';
import 'package:pharmacy/app_features/cart/domain/usecases/add_to_cart_usecase.dart';

class AddToCartRepository extends AddToCartBaseRepository {
  final AddToCartBaseRemoteDataSource baseRemoteDataSource;

  AddToCartRepository(this.baseRemoteDataSource);

  @override
  Future<Either<dynamic, AddToCartResponseEntity>> call({
    required AddToCartParameters parameters,
  }) async {
    try {
      final response = await baseRemoteDataSource.AddToCart(
        parameters: parameters,
      );
      return Right(response);
    } catch (e) {
      return Left(e);
    }
  }
}

