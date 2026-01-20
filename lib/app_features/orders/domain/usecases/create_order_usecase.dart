import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:pharmacy/app_features/orders/domain/entities/create_order_entity.dart';
import 'package:pharmacy/app_features/orders/domain/repositories/create_order_repo_base.dart';

import '../../../../../core/base_usecase/base_usecase.dart';

class CreateOrderUseCase
    extends BaseUseCase<CreateOrderResponseEntity, CreateOrderParameters> {
  final CreateOrderBaseRepository baseRepository;

  CreateOrderUseCase({required this.baseRepository});

  @override
  Future<Either<dynamic, CreateOrderResponseEntity>> call(
    CreateOrderParameters parameters,
  ) async {
    return await baseRepository.call(parameters: parameters);
  }
}

class CreateOrderParameters extends Equatable {
  final String line1;
  final String line2;
  final String city;
  final String state;
  final String zip;
  final String country;
  final String phone;
  final String couponCode;
  final String notes;
  final String productId;

  const CreateOrderParameters({
    required this.line1,
    required this.line2,
    required this.city,
    required this.state,
    required this.zip,
    required this.country,
    required this.phone,
    required this.couponCode,
    required this.notes,
    required this.productId,
  });

  @override
  List<Object?> get props => [
    line1,
    line2,
    city,
    state,
    zip,
    country,
    phone,
    couponCode,
    notes,
    productId,
  ];
}
