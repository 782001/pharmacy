import 'package:dartz/dartz.dart';
import 'package:pharmacy/app_features/wishlist/data/data_sources/get_wishlist_items_remote_ds.dart';
import 'package:pharmacy/app_features/wishlist/domain/entities/get_wishlist_items_entity.dart';
import 'package:pharmacy/app_features/wishlist/domain/repositories/get_wishlist_items_repo_base.dart';
import 'package:pharmacy/core/base_usecase/base_usecase.dart';

class GetWishlistItemsRepository extends GetWishlistItemsBaseRepository {
  final GetWishlistItemsBaseRemoteDataSource baseRemoteDataSource;

  GetWishlistItemsRepository(this.baseRemoteDataSource);

  @override
  Future<Either<dynamic, GetWishlistItemsResponseEntity>> call({
    required NoParemeters parameters,
  }) async {
    try {
      final response = await baseRemoteDataSource.GetWishlistItems(
        parameters: parameters,
      );
      return Right(response);
    } catch (e) {
      return Left(e);
    }
  }
}

