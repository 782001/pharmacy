import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:pharmacy/app_features/complaints/domain/entities/get_single_complaint_entity.dart';
import 'package:pharmacy/app_features/complaints/domain/repositories/get_single_complaint_repo_base.dart';

import '../../../../core/base_usecase/base_usecase.dart';

class GetSingleComplaintUseCase
    extends BaseUseCase<GetSingleComplaintResponseEntity, GetSingleComplaintParameters> {
  final GetSingleComplaintBaseRepository baseRepository;

  GetSingleComplaintUseCase({required this.baseRepository});

  @override
  Future<Either<dynamic, GetSingleComplaintResponseEntity>> call(
      GetSingleComplaintParameters parameters) async {
    return await baseRepository.call(parameters: parameters);
  }
}

class GetSingleComplaintParameters extends Equatable {
  final String complaintId;

  const GetSingleComplaintParameters({
    required this.complaintId,
  });

  @override
  List<Object?> get props => [complaintId];
}
