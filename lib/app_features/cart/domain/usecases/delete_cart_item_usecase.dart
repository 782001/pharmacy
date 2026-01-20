import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:pharmacy/app_features/cart/domain/entities/delete_cart_item_entity.dart';
import 'package:pharmacy/app_features/cart/domain/repositories/delete_cart_item_repo_base.dart';

import '../../../../../core/base_usecase/base_usecase.dart';

class DeleteCartItemUseCase
    extends BaseUseCase<DeleteCartItemResponseEntity, DeleteCartItemParameters> {
  final DeleteCartItemBaseRepository baseRepository;

  DeleteCartItemUseCase({required this.baseRepository});

  @override
  Future<Either<dynamic, DeleteCartItemResponseEntity>> call(
      DeleteCartItemParameters parameters) async {
    return await baseRepository.call(parameters: parameters);
  }
}

class DeleteCartItemParameters extends Equatable {
  final String productId;

  const DeleteCartItemParameters({
    required this.productId,
  });

  @override
  List<Object?> get props => [productId];
}
