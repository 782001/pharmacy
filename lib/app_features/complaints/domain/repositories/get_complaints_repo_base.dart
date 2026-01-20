import 'package:dartz/dartz.dart';
import 'package:dartz/dartz.dart';
import 'package:pharmacy/app_features/complaints/domain/entities/get_complaints_entity.dart';
import 'package:pharmacy/app_features/complaints/domain/usecases/get_complaints_usecase.dart';

abstract class GetComplaintsBaseRepository {
  Future<Either<dynamic, GetComplaintsResponseEntity>> call({
    required GetComplaintsParameters parameters,
  });
}

