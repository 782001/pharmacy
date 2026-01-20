import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:pharmacy/app_features/complaints/domain/entities/get_complaints_entity.dart';
import 'package:pharmacy/app_features/complaints/domain/repositories/get_complaints_repo_base.dart';

import '../../../../../core/base_usecase/base_usecase.dart';

class GetComplaintsUseCase
    extends BaseUseCase<GetComplaintsResponseEntity, GetComplaintsParameters> {
  final GetComplaintsBaseRepository baseRepository;

  GetComplaintsUseCase({required this.baseRepository});

  @override
  Future<Either<dynamic, GetComplaintsResponseEntity>> call(
    GetComplaintsParameters parameters,
  ) async {
    return await baseRepository.call(parameters: parameters);
  }
}

class GetComplaintsParameters extends Equatable {
  const GetComplaintsParameters();

  @override
  List<Object?> get props => [];
}
