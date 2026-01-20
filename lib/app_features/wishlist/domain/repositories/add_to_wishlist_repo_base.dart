import 'package:dartz/dartz.dart';
import 'package:pharmacy/app_features/wishlist/domain/entities/add_to_wishlist_entity.dart';
import 'package:pharmacy/app_features/wishlist/domain/usecases/add_to_wishlist_usecase.dart';

abstract class AddToWishlistBaseRepository {
  Future<Either<dynamic, AddToWishlistResponseEntity>> call({
    required AddToWishlistParameters parameters,
  });
}
