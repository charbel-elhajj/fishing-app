import 'package:click_and_fish/core/services/http_client_service.dart';

abstract class LoginRemoteDataSource {
  void saveToken(String token);
}

class LoginRemoteDataSourceImpl implements LoginRemoteDataSource {
  LoginRemoteDataSourceImpl({required this.client});

  final HttpClientService client;

  @override
  void saveToken(String token) async {
    client.jwt = token;
  }
}
