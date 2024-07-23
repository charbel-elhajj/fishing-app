import 'package:fish_mate/core/error/exceptions.dart';
import 'package:fish_mate/core/services/http_client_service.dart';
import 'package:fish_mate/features/login/data/models/email_login_response_model.dart';
import 'package:fish_mate/features/login/data/models/reset_password_confirmation_response_model.dart';
import 'package:fish_mate/features/login/data/models/reset_password_response_model.dart';

abstract class LoginRemoteDataSource {
  Future<EmailLoginResponseModel> requestEmailLogin(String email, String password);

  Future<ResetPasswordResponseModel> requestResetPassword(String email);

  Future<ResetPasswordConfirmationResponseModel> sendResetPasswordConfirmation(String email, String token, String code);

  Future<void> changePassword(String token, String password);
}

class LoginRemoteDataSourceImpl implements LoginRemoteDataSource {
  LoginRemoteDataSourceImpl({required this.client});

  final HttpClientService client;

  @override
  Future<EmailLoginResponseModel> requestEmailLogin(String email, String password) async {
    await Future.delayed(const Duration(seconds: 2));

    if (email == 'charbel@gmail.com' && password == '1234') {
      return EmailLoginResponseModel(token: 'mytoken');
    }

    throw ServerException();
  }

  @override
  Future<ResetPasswordResponseModel> requestResetPassword(String email) async {
    await Future.delayed(const Duration(seconds: 2));

    if (email == 'charbel@gmail.com') {
      return ResetPasswordResponseModel(email: email, token: '');
    }

    throw ServerException();
  }

  @override
  Future<ResetPasswordConfirmationResponseModel> sendResetPasswordConfirmation(
    String email,
    String token,
    String code,
  ) async {
    await Future.delayed(const Duration(seconds: 2));

    if (code == '000000') {
      return ResetPasswordConfirmationResponseModel(token: 'token');
    }

    throw ServerException();
  }

  @override
  Future<void> changePassword(String token, String password) async {
    await Future.delayed(const Duration(seconds: 2));

    if (password == 'P@ssw0rd') {
      return;
    }

    throw ServerException();
  }
}
