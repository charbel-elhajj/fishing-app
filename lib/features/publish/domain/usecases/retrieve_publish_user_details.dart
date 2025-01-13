import 'package:click_and_fish/core/entities/user_details.dart';
import 'package:click_and_fish/core/error/failures.dart';
import 'package:click_and_fish/core/usecases/usecase.dart';
import 'package:click_and_fish/features/publish/domain/repositories/publish_repository.dart';
import 'package:dartz/dartz.dart';

class RetrievePublishUserDetails extends UseCase<UserDetails, NoParams> {
  RetrievePublishUserDetails({
    required this.repository,
  });

  final PublishRepository repository;

  @override
  Future<Either<Failure, UserDetails>> call(NoParams params) async {
    return repository.retrieveUserDetails();
  }
}
