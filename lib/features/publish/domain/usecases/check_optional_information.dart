import 'package:click_and_fish/features/publish/domain/repositories/publish_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:click_and_fish/core/error/failures.dart';
import 'package:click_and_fish/core/usecases/usecase.dart';

class CheckOptionalInformation extends UseCase<bool, NoParams> {
  CheckOptionalInformation({required this.repository});

  final PublishRepository repository;

  @override
  Future<Either<Failure, bool>> call(NoParams params) async {
    return repository.checkOptionalInformation();
  }
}
