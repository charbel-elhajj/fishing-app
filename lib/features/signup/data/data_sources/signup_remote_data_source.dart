import 'package:dio/dio.dart';
import 'package:click_and_fish/core/models/user_request_model.dart';
import 'package:click_and_fish/core/services/http_client_service.dart';

abstract class SignupRemoteDataSource {
  Future<bool> checkEmailExitance(String email);
  Future<bool> checkPhoneExitance(String phoneNumber);

  Future<bool> sendEmailConfirmation(String email, String code);

  Future<bool> sendPhoneConfirmation(String phone, String code);

  Future<String> requestSignup(UserRequestModel request);

  void saveToken(String token);
}

class SignupRemoteDataSourceImpl implements SignupRemoteDataSource {
  SignupRemoteDataSourceImpl({required this.client});

  final HttpClientService client;

  @override
  Future<bool> checkEmailExitance(String email) async {
    await Future.delayed(const Duration(seconds: 1));

    return email == 'charbel@gmail.com';
  }

  @override
  Future<bool> checkPhoneExitance(String phoneNumber) async {
    await Future.delayed(const Duration(seconds: 1));

    return phoneNumber == '+33612345678';
  }

  @override
  Future<bool> sendEmailConfirmation(String email, String code) async {
    await Future.delayed(const Duration(seconds: 2));

    if (code == '000000') {
      return true;
    }

    return false;
  }

  @override
  Future<bool> sendPhoneConfirmation(String phone, String code) async {
    await Future.delayed(const Duration(seconds: 2));

    if (code == '000000') {
      return true;
    }

    return false;
  }

  @override
  Future<String> requestSignup(UserRequestModel request) async {
    await Future.delayed(const Duration(seconds: 2));

    if (request.firstName == 'Charbel') {
      return 'token';
    }

    throw Exception();
  }

  @override
  void saveToken(String token) async {
    client.jwt = token;

    try {
      final response = await client.get(RequestOptions(path: '/test/hello'));
      print(response.data);
    } on Exception catch (e) {
      print(e);
    }
  }
}
