import 'package:dartz/dartz.dart';
import 'package:fish_mate/core/error/failures.dart';
import 'package:fish_mate/core/usecases/usecase.dart';
import 'package:fish_mate/features/profile/domain/entities/profile.dart';
import 'package:fish_mate/features/profile/domain/repositories/profile_repository.dart';

class FetchProfile extends UseCase<Profile, NoParams> {
  FetchProfile({required this.repository});

  final ProfileRepository repository;

  @override
  Future<Either<Failure, Profile>> call(NoParams params) {
    return repository.fetchProfile();
  }
}
