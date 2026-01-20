import 'package:dartz/dartz.dart';
import 'package:pharmacy/app_features/wishlist/domain/entities/remove_from_wishlist_entity.dart';
import 'package:pharmacy/app_features/wishlist/domain/usecases/remove_from_wishlist_usecase.dart';

abstract class RemoveFromWishlistBaseRepository {
  Future<Either<dynamic, RemoveFromWishlistResponseEntity>> call({
    required RemoveFromWishlistParameters parameters,
  });
}
