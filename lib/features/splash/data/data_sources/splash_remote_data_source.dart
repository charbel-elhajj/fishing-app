import 'package:click_and_fish/core/services/http_client_service.dart';

abstract class SplashRemoteDataSource {}

class SplashRemoteDataSourceImpl implements SplashRemoteDataSource {
  final HttpClientService client;

  SplashRemoteDataSourceImpl({required this.client});
}
