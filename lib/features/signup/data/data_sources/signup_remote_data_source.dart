import 'package:click_and_fish/core/error/exceptions.dart';
import 'package:click_and_fish/core/models/user_details_model.dart';
import 'package:click_and_fish/features/signup/data/models/user_model.dart';
import 'package:dio/dio.dart';
import 'package:click_and_fish/core/models/user_request_model.dart';
import 'package:click_and_fish/core/services/http_client_service.dart';

abstract class SignupRemoteDataSource {
  Future<void> sendPhoneConfirmation(String dialCode, String phone, String code);

  Future<UserDetailsModel> requestSignup(UserRequestModel request);

  Future<UserModel> retrieveUser();

  Future<UserDetailsModel> retrieveUserDetails();

  Future<void> sendConfirmationSms(String dialCode, String phone);

  Future<void> sendEmailConfirmation();
}

class SignupRemoteDataSourceImpl implements SignupRemoteDataSource {
  SignupRemoteDataSourceImpl({required this.client});

  final HttpClientService client;

  @override
  Future<void> sendPhoneConfirmation(String dialCode, String phone, String code) async {
    try {
      final formData = {
        'phone': phone,
        'dialCode': dialCode,
        'code': code,
      };

      await client.post(RequestOptions(path: '/users/phone/verify', data: formData));
    } on Exception catch (_) {
      throw ServerException();
    }
  }

  @override
  Future<UserDetailsModel> requestSignup(UserRequestModel request) async {
    final data = request.toJson();
    final response = await client.post(RequestOptions(path: '/users/', data: data));

    if (response.data != null) {
      final json = response.data as Map<String, dynamic>;
      return UserDetailsModel.fromJson(json);
    } else {
      throw ServerException();
    }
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
    final response = await client.get(RequestOptions(path: '/users/details'));

    if (response.data != null) {
      final json = response.data as Map<String, dynamic>;
      return UserDetailsModel.fromJson(json);
    } else {
      throw ServerException();
    }
  }

  @override
  Future<void> sendConfirmationSms(String dialCode, String phone) async {
    try {
      final formData = {
        'phone': phone,
        'dialCode': dialCode,
      };

      await client.post(RequestOptions(path: '/users/phone/sendVerificationCode', data: formData));
    } on Exception catch (_) {
      throw ServerException();
    }
  }

  @override
  Future<void> sendEmailConfirmation() async {
    try {
      await client.post(RequestOptions(path: '/users/email/sendEmailConfirmation'));
    } on Exception catch (_) {
      throw ServerException();
    }
  }
}
