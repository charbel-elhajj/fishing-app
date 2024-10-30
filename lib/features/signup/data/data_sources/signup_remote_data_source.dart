import 'package:click_and_fish/core/error/exceptions.dart';
import 'package:click_and_fish/core/models/user_details_model.dart';
import 'package:click_and_fish/core/utils/enums.dart';
import 'package:click_and_fish/features/signup/data/models/user_model.dart';
import 'package:dio/dio.dart';
import 'package:click_and_fish/core/models/user_request_model.dart';
import 'package:click_and_fish/core/services/http_client_service.dart';

abstract class SignupRemoteDataSource {
  Future<bool> checkPhoneExitance(String phoneNumber);

  Future<bool> sendPhoneConfirmation(String dialCode, String phone, String code);

  Future<void> requestSignup(UserRequestModel request);

  Future<UserModel> retrieveUser();

  Future<UserDetailsModel> retrieveUserDetails();

  Future<void> sendConfirmationSms(String dialCode, String phone);
}

class SignupRemoteDataSourceImpl implements SignupRemoteDataSource {
  SignupRemoteDataSourceImpl({required this.client});

  final HttpClientService client;

  @override
  Future<bool> checkPhoneExitance(String phoneNumber) async {
    await Future.delayed(const Duration(seconds: 1));

    return phoneNumber == '+33612345678';
  }

  @override
  Future<bool> sendPhoneConfirmation(String dialCode, String phone, String code) async {
    await Future.delayed(const Duration(seconds: 2));

    if (code == '000000') {
      return true;
    }

    return false;
  }

  @override
  Future<void> requestSignup(UserRequestModel request) async {
    final data = request.toJson();

    await client.post(RequestOptions(
      path: '/users/',
      data: data,
    ));
  }

  @override
  Future<UserModel> retrieveUser() async {
    final response = await client.get(RequestOptions(path: '/users/'));

    if (response.data != null) {
      final json = response.data as Map<String, dynamic>;
      return UserModel.fromJson(json);
    } else {
      throw ServerException();
    }
  }

  @override
  Future<UserDetailsModel> retrieveUserDetails() async {
    // final response = await client.get(RequestOptions(path: '/users/details'));

    // if (response.data != null) {
    //   final json = response.data as Map<String, dynamic>;
    //   return UserDetailsModel.fromJson(json);
    // } else {
    //   throw ServerException();
    // }

    return UserDetailsModel(
      firstName: 'firstName',
      lastName: 'lastName',
      birthDate: 972327869000,
      phone: null,
      dialCode: null,
      level: Levels.beginner,
      country: 'FR',
      language: 'fr',
      boats: [],
      profilePhoto: null,
      hasVerifiedIdentity: false,
      bankInformation: null,
    );
  }

  @override
  Future<void> sendConfirmationSms(String dialCode, String phone) async {
    await Future.delayed(const Duration(seconds: 1));
  }
}
