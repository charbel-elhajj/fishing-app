import 'package:click_and_fish/core/services/http_client_service.dart';

abstract class LoginRemoteDataSource {}

class LoginRemoteDataSourceImpl implements LoginRemoteDataSource {
  LoginRemoteDataSourceImpl({required this.client});

  final HttpClientService client;
}
