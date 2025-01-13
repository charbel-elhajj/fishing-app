import 'package:click_and_fish/core/services/authentication_service.dart';
import 'package:dio/dio.dart';

class HttpClientService {
  final Dio httpClient;
  final String url;
  final String? userAgent;
  String? locale;
  final AuthenticationService authenticationService;

  HttpClientService({
    required this.url,
    required this.authenticationService,
    this.userAgent,
    this.locale,
    List<Interceptor> interceptors = const [],
  }) : httpClient = Dio(
          BaseOptions(
            baseUrl: url,
          ),
        )..interceptors.addAll(interceptors);

  Future<Options> _generateRequestOptions(RequestOptions config) async {
    final jwt = await _validAccessToken;
    if (await jwt != null) {
      config.headers['Authorization'] = 'Bearer $jwt';
    }

    if (userAgent != null) {
      config.headers['User-Agent'] = userAgent;
    }

    if (locale != null) {
      config.headers['Accept-Language'] = locale;
    }

    return Options(headers: config.headers);
  }

  Future<Response> post(RequestOptions config) async {
    return httpClient.post(
      config.path,
      data: config.data,
      options: await _generateRequestOptions(config),
    );
  }

  Future<Response> patch(RequestOptions config) async {
    return httpClient.patch(
      config.path,
      data: config.data,
      options: await _generateRequestOptions(config),
    );
  }

  Future<Response> put(RequestOptions config) async {
    return httpClient.put(
      config.path,
      data: config.data,
      options: await _generateRequestOptions(config),
    );
  }

  Future<Response> get(RequestOptions config, [Map<String, String>? queryParameters]) async {
    return httpClient.get(
      config.path,
      options: await _generateRequestOptions(config),
      queryParameters: queryParameters,
    );
  }

  Future<Response> delete(RequestOptions config) async {
    return httpClient.delete(
      config.path,
      data: config.data,
      options: await _generateRequestOptions(config),
    );
  }

  Future<String?> get _validAccessToken => authenticationService.getValidAccessToken();
}
