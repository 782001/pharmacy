import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:pharmacy/app_features/complaints/domain/entities/submit_complaints_entity.dart';
import 'package:pharmacy/app_features/complaints/domain/repositories/submit_complaints_repo_base.dart';

import '../../../../../core/base_usecase/base_usecase.dart';

class SubmitComplaintsUseCase
    extends BaseUseCase<SubmitComplaintResponseEntity, SubmitComplaintsParameters> {
  final SubmitComplaintsBaseRepository baseRepository;

  SubmitComplaintsUseCase({required this.baseRepository});

  @override
  Future<Either<dynamic, SubmitComplaintResponseEntity>> call(
      SubmitComplaintsParameters parameters) async {
    return await baseRepository.call(parameters: parameters);
  }
}



class SubmitComplaintsParameters extends Equatable {
  final String orderId;
  final String subject;
  final String message;
  final File? attachment; // nullable, in case no file is provided

  const SubmitComplaintsParameters({
    required this.orderId,
    required this.subject,
    required this.message,
    this.attachment,
  });

  @override
  List<Object?> get props => [orderId, subject, message, attachment];
}
