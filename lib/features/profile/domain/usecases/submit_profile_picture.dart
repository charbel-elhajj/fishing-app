import 'dart:io';

import 'package:click_and_fish/features/profile/domain/repositories/profile_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:click_and_fish/core/error/failures.dart';
import 'package:click_and_fish/core/usecases/usecase.dart';

class SubmitProfilePicture extends UseCase<Null, File> {
  SubmitProfilePicture({required this.repository});

  final ProfileRepository repository;

  @override
  Future<Either<Failure, Null>> call(File params) {
    return repository.submitProfilePicture(params);
  }
}
