import 'package:dartz/dartz.dart';
import 'package:pharmacy/app_features/wishlist/domain/entities/get_wishlist_items_entity.dart';
import 'package:pharmacy/app_features/wishlist/domain/repositories/get_wishlist_items_repo_base.dart';

import '../../../../../core/base_usecase/base_usecase.dart';

class GetWishlistItemsUseCase
    extends BaseUseCase<GetWishlistItemsResponseEntity, NoParemeters> {
  final GetWishlistItemsBaseRepository baseRepository;

  GetWishlistItemsUseCase({required this.baseRepository});

  @override
  Future<Either<dynamic, GetWishlistItemsResponseEntity>> call(
    NoParemeters parameters,
  ) async {
    return await baseRepository.call(parameters: parameters);
  }
}
