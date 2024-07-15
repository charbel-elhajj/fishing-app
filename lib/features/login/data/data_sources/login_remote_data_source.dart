import 'package:fish_mate/core/error/exceptions.dart';
import 'package:fish_mate/core/services/http_client_service.dart';
import 'package:fish_mate/features/login/data/models/email_login_response_model.dart';

abstract class LoginRemoteDataSource {
  Future<EmailLoginResponseModel> requestEmailLogin(String email, String password);

  Future<bool> requestResetPassword(String email);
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
  Future<bool> requestResetPassword(String email) async {
    await Future.delayed(const Duration(seconds: 2));

    if (email == 'charbel@gmail.com') {
      return true;
    }

    return false;
  }
}
