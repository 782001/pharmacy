import 'package:dartz/dartz.dart';
import 'package:dartz/dartz.dart';
import 'package:pharmacy/app_features/wishlist/domain/entities/get_wishlist_items_entity.dart';
import 'package:pharmacy/core/base_usecase/base_usecase.dart';

abstract class GetWishlistItemsBaseRepository {
  Future<Either<dynamic, GetWishlistItemsResponseEntity>> call({
    required NoParemeters parameters,
  });
}

