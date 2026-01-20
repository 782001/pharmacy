import 'package:dartz/dartz.dart';
import 'package:dartz/dartz.dart';
import 'package:pharmacy/app_features/complaints/domain/entities/get_single_complaint_entity.dart';
import 'package:pharmacy/app_features/complaints/domain/usecases/get_single_complaint_usecase.dart';

abstract class GetSingleComplaintBaseRepository {
  Future<Either<dynamic, GetSingleComplaintResponseEntity>> call({
    required GetSingleComplaintParameters parameters,
  });
}

