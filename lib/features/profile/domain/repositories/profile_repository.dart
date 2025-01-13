import 'dart:io';

import 'package:click_and_fish/features/profile/domain/entities/identity_proof_request.dart';
import 'package:dartz/dartz.dart';
import 'package:click_and_fish/core/error/failures.dart';
import 'package:click_and_fish/features/profile/domain/entities/profile.dart';

abstract class ProfileRepository {
  Future<Either<Failure, Profile>> fetchProfile();
  Future<Either<Failure, Null>> deleteProfile();

  Future<Either<Failure, Null>> submitProfilePicture(File file);

  Future<Either<Failure, Null>> submitIdentityProof(IdentityProofRequest proof);
}
