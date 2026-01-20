import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:pharmacy/app_features/wishlist/domain/entities/add_to_wishlist_entity.dart';
import 'package:pharmacy/app_features/wishlist/domain/repositories/add_to_wishlist_repo_base.dart';

import '../../../../core/base_usecase/base_usecase.dart';

class AddToWishlistUseCase
    extends BaseUseCase<AddToWishlistResponseEntity, AddToWishlistParameters> {
  final AddToWishlistBaseRepository baseRepository;

  AddToWishlistUseCase({required this.baseRepository});

  @override
  Future<Either<dynamic, AddToWishlistResponseEntity>> call(
    AddToWishlistParameters parameters,
  ) async {
    return await baseRepository.call(parameters: parameters);
  }
}

class AddToWishlistParameters extends Equatable {
  final String productId;

  const AddToWishlistParameters({required this.productId});

  @override
  List<Object?> get props => [productId];
}
