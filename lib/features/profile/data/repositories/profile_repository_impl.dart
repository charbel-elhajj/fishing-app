import 'dart:io';

import 'package:click_and_fish/features/profile/domain/entities/identity_proof_request.dart';
import 'package:click_and_fish/features/profile/domain/entities/profile.dart';
import 'package:dartz/dartz.dart';
import 'package:click_and_fish/core/error/failures.dart';
import 'package:click_and_fish/features/profile/data/data_sources/profile_remote_data_source.dart';
import 'package:click_and_fish/features/profile/domain/repositories/profile_repository.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  final ProfileRemoteDataSource remoteDataSource;

  ProfileRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, Profile>> fetchProfile() async {
    try {
      final result = await remoteDataSource.fetchProfile();

      return Right(result);
    } on Exception catch (_) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, Null>> deleteProfile() async {
    try {
      await remoteDataSource.deleteProfile();

      return Right(null);
    } on Exception catch (_) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, Null>> submitProfilePicture(File file) async {
    try {
      await remoteDataSource.submitProfilePicture(file);

      return Right(null);
    } on Exception catch (_) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, Null>> submitIdentityProof(IdentityProofRequest proof) async {
    try {
      await remoteDataSource.submitIdentityProof(proof);

      return Right(null);
    } on Exception catch (_) {
      return Left(ServerFailure());
    }
  }
}
