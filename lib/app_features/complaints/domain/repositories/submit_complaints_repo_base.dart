import 'package:dartz/dartz.dart';
import 'package:pharmacy/app_features/complaints/domain/entities/submit_complaints_entity.dart';
import 'package:pharmacy/app_features/complaints/domain/usecases/submit_complaints_usecase.dart';

abstract class SubmitComplaintsBaseRepository {
  Future<Either<dynamic, SubmitComplaintResponseEntity>> call({
    required SubmitComplaintsParameters parameters,
  });
}
