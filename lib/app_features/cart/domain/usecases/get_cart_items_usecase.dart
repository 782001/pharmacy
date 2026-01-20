import 'package:dartz/dartz.dart';
import 'package:pharmacy/app_features/cart/domain/entities/get_cart_items_entity.dart';
import 'package:pharmacy/app_features/cart/domain/repositories/get_cart_items_repo_base.dart';

import '../../../../../core/base_usecase/base_usecase.dart';

class GetCartItemsUseCase
    extends BaseUseCase<GetCartItemsResponseEntity, NoParemeters> {
  final GetCartItemsBaseRepository baseRepository;

  GetCartItemsUseCase({required this.baseRepository});

  @override
  Future<Either<dynamic, GetCartItemsResponseEntity>> call(
    NoParemeters parameters,
  ) async {
    return await baseRepository.call(parameters: parameters);
  }
}
