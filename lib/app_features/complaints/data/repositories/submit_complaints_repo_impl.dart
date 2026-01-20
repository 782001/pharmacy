import 'package:dartz/dartz.dart';
import 'package:pharmacy/app_features/complaints/data/data_sources/submit_complaints_remote_ds.dart';
import 'package:pharmacy/app_features/complaints/domain/entities/submit_complaints_entity.dart';
import 'package:pharmacy/app_features/complaints/domain/repositories/submit_complaints_repo_base.dart';
import 'package:pharmacy/app_features/complaints/domain/usecases/submit_complaints_usecase.dart';

class SubmitComplaintsRepository extends SubmitComplaintsBaseRepository {
  final SubmitComplaintsBaseRemoteDataSource baseRemoteDataSource;

  SubmitComplaintsRepository(this.baseRemoteDataSource);

  @override
  Future<Either<dynamic, SubmitComplaintResponseEntity>> call({
    required SubmitComplaintsParameters parameters,
  }) async {
    try {
      final response = await baseRemoteDataSource.SubmitComplaints(
        parameters: parameters,
      );
      return Right(response);
    } catch (e) {
      return Left(e);
    }
  }
}

