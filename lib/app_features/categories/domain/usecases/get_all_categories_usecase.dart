import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:pharmacy/app_features/categories/domain/entities/get_all_categories_entity.dart';
import 'package:pharmacy/app_features/categories/domain/repositories/get_all_categories_repo_base.dart';

import '../../../../../core/base_usecase/base_usecase.dart';

class GetAllCategoriesUseCase
    extends BaseUseCase<GetAllCategoriesResponseEntity, GetAllCategoriesParameters> {
  final GetAllCategoriesBaseRepository baseRepository;

  GetAllCategoriesUseCase({required this.baseRepository});

  @override
  Future<Either<dynamic, GetAllCategoriesResponseEntity>> call(
      GetAllCategoriesParameters parameters) async {
    return await baseRepository.call(parameters: parameters);
  }
}

class GetAllCategoriesParameters extends Equatable {
  

  const GetAllCategoriesParameters();

  @override
  List<Object?> get props => [];
}
