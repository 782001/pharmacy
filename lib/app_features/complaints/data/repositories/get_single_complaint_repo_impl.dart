import 'package:dartz/dartz.dart';
import 'package:pharmacy/app_features/complaints/data/data_sources/get_single_complaint_remote_ds.dart';
import 'package:pharmacy/app_features/complaints/domain/entities/get_single_complaint_entity.dart';
import 'package:pharmacy/app_features/complaints/domain/repositories/get_single_complaint_repo_base.dart';
import 'package:pharmacy/app_features/complaints/domain/usecases/get_single_complaint_usecase.dart';

class GetSingleComplaintRepository extends GetSingleComplaintBaseRepository {
  final GetSingleComplaintBaseRemoteDataSource baseRemoteDataSource;

  GetSingleComplaintRepository(this.baseRemoteDataSource);

  @override
  Future<Either<dynamic, GetSingleComplaintResponseEntity>> call({
    required GetSingleComplaintParameters parameters,
  }) async {
    try {
      final response = await baseRemoteDataSource.GetSingleComplaint(
        parameters: parameters,
      );
      return Right(response);
    } catch (e) {
      return Left(e);
    }
  }
}

