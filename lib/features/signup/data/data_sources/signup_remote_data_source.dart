import 'package:click_and_fish/core/error/exceptions.dart';
import 'package:click_and_fish/features/signup/data/models/user_model.dart';
import 'package:dio/dio.dart';
import 'package:click_and_fish/core/models/user_request_model.dart';
import 'package:click_and_fish/core/services/http_client_service.dart';

abstract class SignupRemoteDataSource {
  Future<bool> checkPhoneExitance(String phoneNumber);

  Future<bool> sendPhoneConfirmation(String phone, String code);

  Future<void> requestSignup(UserRequestModel request);

  void saveToken(String token);

  Future<UserModel> retrieveUser();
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
  Future<bool> sendPhoneConfirmation(String phone, String code) async {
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
      path: '/user',
      data: data,
    ));
  }

  @override
  void saveToken(String token) async {
    client.jwt = token;
  }

  @override
  Future<UserModel> retrieveUser() async {
    final response = await client.get(RequestOptions(path: '/user'));

    if (response.data != null) {
      final json = response.data as Map<String, dynamic>;
      return UserModel.fromJson(json);
    } else {
      throw ServerException();
    }
  }
}
