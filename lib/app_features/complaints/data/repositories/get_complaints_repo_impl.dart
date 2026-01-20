import 'package:dartz/dartz.dart';
import 'package:pharmacy/app_features/complaints/data/data_sources/get_complaints_remote_ds.dart';
import 'package:pharmacy/app_features/complaints/domain/entities/get_complaints_entity.dart';
import 'package:pharmacy/app_features/complaints/domain/repositories/get_complaints_repo_base.dart';
import 'package:pharmacy/app_features/complaints/domain/usecases/get_complaints_usecase.dart';

class GetComplaintsRepository extends GetComplaintsBaseRepository {
  final GetComplaintsBaseRemoteDataSource baseRemoteDataSource;

  GetComplaintsRepository(this.baseRemoteDataSource);

  @override
  Future<Either<dynamic, GetComplaintsResponseEntity>> call({
    required GetComplaintsParameters parameters,
  }) async {
    try {
      final response = await baseRemoteDataSource.GetComplaints(
        parameters: parameters,
      );
      return Right(response);
    } catch (e) {
      return Left(e);
    }
  }
}

