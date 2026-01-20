import 'package:dartz/dartz.dart';
import 'package:pharmacy/app_features/wishlist/data/data_sources/remove_from_wishlist_remote_ds.dart';
import 'package:pharmacy/app_features/wishlist/domain/entities/remove_from_wishlist_entity.dart';
import 'package:pharmacy/app_features/wishlist/domain/repositories/remove_from_wishlist_repo_base.dart';
import 'package:pharmacy/app_features/wishlist/domain/usecases/remove_from_wishlist_usecase.dart';

class RemoveFromWishlistRepository extends RemoveFromWishlistBaseRepository {
  final RemoveFromWishlistBaseRemoteDataSource baseRemoteDataSource;

  RemoveFromWishlistRepository(this.baseRemoteDataSource);

  @override
  Future<Either<dynamic, RemoveFromWishlistResponseEntity>> call({
    required RemoveFromWishlistParameters parameters,
  }) async {
    try {
      final response = await baseRemoteDataSource.RemoveFromWishlist(
        parameters: parameters,
      );
      return Right(response);
    } catch (e) {
      return Left(e);
    }
  }
}

