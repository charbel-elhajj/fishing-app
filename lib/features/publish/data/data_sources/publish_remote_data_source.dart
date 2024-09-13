import 'package:click_and_fish/core/services/http_client_service.dart';

abstract class PublishRemoteDataSource {}

class PublishRemoteDataSourceImpl implements PublishRemoteDataSource {
  final HttpClientService client;

  PublishRemoteDataSourceImpl({required this.client});
}
