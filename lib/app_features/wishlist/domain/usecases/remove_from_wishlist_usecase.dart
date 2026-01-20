import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:pharmacy/app_features/wishlist/domain/entities/remove_from_wishlist_entity.dart';
import 'package:pharmacy/app_features/wishlist/domain/repositories/remove_from_wishlist_repo_base.dart';

import '../../../../../core/base_usecase/base_usecase.dart';

class RemoveFromWishlistUseCase
    extends BaseUseCase<RemoveFromWishlistResponseEntity, RemoveFromWishlistParameters> {
  final RemoveFromWishlistBaseRepository baseRepository;

  RemoveFromWishlistUseCase({required this.baseRepository});

  @override
  Future<Either<dynamic, RemoveFromWishlistResponseEntity>> call(
      RemoveFromWishlistParameters parameters) async {
    return await baseRepository.call(parameters: parameters);
  }
}

class RemoveFromWishlistParameters extends Equatable {
  final String productId;

  const RemoveFromWishlistParameters({
    required this.productId,
  });

  @override
  List<Object?> get props => [productId];
}
