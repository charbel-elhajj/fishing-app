import 'package:click_and_fish/core/services/authentication_service.dart';
import 'package:click_and_fish/features/profile/domain/repositories/profile_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:click_and_fish/core/error/failures.dart';
import 'package:click_and_fish/core/usecases/usecase.dart';

class DeleteAccount extends UseCase<Null, NoParams> {
  DeleteAccount({
    required this.profileRepository,
    required this.authenticationService,
  });

  final ProfileRepository profileRepository;
  final AuthenticationService authenticationService;

  @override
  Future<Either<Failure, Null>> call(NoParams params) async {
    try {
      final result = await profileRepository.deleteProfile();

      if (result.isRight()) {
        await authenticationService.endSession();
        return Right(null);
      } else {
        return Left(ProfileDeletionFailure());
      }
    } on Exception catch (_) {
      return Left(ProfileDeletionFailure());
    }
  }
}
