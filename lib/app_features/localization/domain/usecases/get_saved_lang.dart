import 'package:dartz/dartz.dart';
import 'package:pharmacy/core/base_usecase/base_usecase.dart';
import 'package:pharmacy/core/error/failures.dart';

import '../repositories/lang_repository.dart';

class GetSavedLangUseCase implements BaseUseCase<String, NoParemeters> {
  final LangRepository langRepository;
  GetSavedLangUseCase({required this.langRepository});
  @override
  Future<Either<Failure, String>> call(NoParemeters params) async {
    return await langRepository.getSavedLang();
  }
}
