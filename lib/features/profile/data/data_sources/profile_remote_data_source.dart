import 'dart:io';

import 'package:click_and_fish/core/error/exceptions.dart';
import 'package:click_and_fish/core/services/http_client_service.dart';
import 'package:click_and_fish/core/utils/enums.dart';
import 'package:click_and_fish/features/profile/domain/entities/identity_proof_request.dart';
import 'package:click_and_fish/features/profile/domain/entities/profile.dart';
import 'package:dio/dio.dart';
import 'package:enum_to_string/enum_to_string.dart';

abstract class ProfileRemoteDataSource {
  Future<Profile> fetchProfile();

  Future<void> deleteProfile();

  Future<void> submitProfilePicture(File file);

  Future<void> submitIdentityProof(IdentityProofRequest proof);
}

class ProfileRemoteDataSourceImpl implements ProfileRemoteDataSource {
  final HttpClientService client;

  ProfileRemoteDataSourceImpl({required this.client});

  @override
  Future<Profile> fetchProfile() async {
    await Future.delayed(const Duration(seconds: 1));

    return Profile(
      firstName: 'Lorem',
      lastName: 'IPSUM',
      level: Levels.intermediate,
      rating: 2.4568,
      isVerified: true,
      completedTrips: 10,
      canceledTrips: 1,
      memberSince: DateTime(2024),
      verifiedId: true,
      verifiedEmail: true,
      verifiedPhone: false,
      description:
          'Lorem ipsum dolor sit amet, consectetur adipiscing elit.\n Sed non risus. Suspendisse lectus tortor, dignissim sit amet, adipiscing nec, ultricies sed, dolor.',
      totalPublishedTrips: 11,
      imageUrl: 'https://t3.ftcdn.net/jpg/02/99/04/20/360_F_299042079_vGBD7wIlSeNl7vOevWHiL93G4koMM967.jpg',
      birthDate: DateTime(2000),
      boats: [],
      email: 'charbel@gmail.com',
      phone: '+3312345678',
    );
  }

  @override
  Future<void> deleteProfile() {
    return client.delete(RequestOptions(path: '/users/'));
  }

  @override
  Future<void> submitProfilePicture(File file) async {
    final filePath = file.path;
    try {
      final multipartFile = await MultipartFile.fromFile(filePath, filename: filePath.split('/').last);
      final formData = FormData.fromMap({'file': multipartFile});

      await client.post(RequestOptions(path: '/users/profilePhoto', data: formData));
    } on Exception catch (_) {
      throw ServerException();
    }
  }

  @override
  Future<void> submitIdentityProof(IdentityProofRequest proof) async {
    final filePath = proof.file?.path;

    try {
      final multipartFile =
          filePath != null ? await MultipartFile.fromFile(filePath, filename: filePath.split('/').last) : null;
      final formData = FormData.fromMap({
        'fullName': proof.fullName,
        'idProofType': EnumToString.convertToString(proof.idProofType),
        'file': multipartFile,
      });

      await client.post(RequestOptions(path: '/users/identity', data: formData));
    } on Exception catch (_) {
      throw ServerException();
    }
  }
}
