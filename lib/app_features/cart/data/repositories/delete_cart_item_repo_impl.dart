import 'package:dartz/dartz.dart';
import 'package:pharmacy/app_features/cart/data/data_sources/delete_cart_item_remote_ds.dart';
import 'package:pharmacy/app_features/cart/domain/entities/delete_cart_item_entity.dart';
import 'package:pharmacy/app_features/cart/domain/repositories/delete_cart_item_repo_base.dart';
import 'package:pharmacy/app_features/cart/domain/usecases/delete_cart_item_usecase.dart';

class DeleteCartItemRepository extends DeleteCartItemBaseRepository {
  final DeleteCartItemBaseRemoteDataSource baseRemoteDataSource;

  DeleteCartItemRepository(this.baseRemoteDataSource);

  @override
  Future<Either<dynamic, DeleteCartItemResponseEntity>> call({
    required DeleteCartItemParameters parameters,
  }) async {
    try {
      final response = await baseRemoteDataSource.DeleteCartItem(
        parameters: parameters,
      );
      return Right(response);
    } catch (e) {
      return Left(e);
    }
  }
}

