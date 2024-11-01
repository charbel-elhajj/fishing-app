import 'package:dartz/dartz.dart';
import 'package:click_and_fish/core/error/failures.dart';
import 'package:click_and_fish/core/usecases/usecase.dart';
import 'package:click_and_fish/features/profile/domain/entities/profile.dart';
import 'package:click_and_fish/features/profile/domain/repositories/profile_repository.dart';

class FetchProfile extends UseCase<Profile, NoParams> {
  FetchProfile({required this.repository});

  final ProfileRepository repository;

  @override
  Future<Either<Failure, Profile>> call(NoParams params) {
    return repository.fetchProfile();
  }
}
