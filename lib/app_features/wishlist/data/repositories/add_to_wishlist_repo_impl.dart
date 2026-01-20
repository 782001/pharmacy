import 'package:dartz/dartz.dart';
import 'package:pharmacy/app_features/wishlist/data/data_sources/add_to_wishlist_remote_ds.dart';
import 'package:pharmacy/app_features/wishlist/domain/entities/add_to_wishlist_entity.dart';
import 'package:pharmacy/app_features/wishlist/domain/repositories/add_to_wishlist_repo_base.dart';
import 'package:pharmacy/app_features/wishlist/domain/usecases/add_to_wishlist_usecase.dart';

class AddToWishlistRepository extends AddToWishlistBaseRepository {
  final AddToWishlistBaseRemoteDataSource baseRemoteDataSource;

  AddToWishlistRepository(this.baseRemoteDataSource);

  @override
  Future<Either<dynamic, AddToWishlistResponseEntity>> call({
    required AddToWishlistParameters parameters,
  }) async {
    try {
      final response = await baseRemoteDataSource.AddToWishlist(
        parameters: parameters,
      );
      return Right(response);
    } catch (e) {
      return Left(e);
    }
  }
}

