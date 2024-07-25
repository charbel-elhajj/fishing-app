import 'package:fish_mate/core/services/http_client_service.dart';

abstract class SignupRemoteDataSource {
  Future<bool> checkEmailExitance(String email);
}

class SignupRemoteDataSourceImpl implements SignupRemoteDataSource {
  SignupRemoteDataSourceImpl({required this.client});

  final HttpClientService client;

  @override
  Future<bool> checkEmailExitance(String email) async {
    await Future.delayed(const Duration(seconds: 1));

    return email == 'charbel@gmail.com';
  }
}
