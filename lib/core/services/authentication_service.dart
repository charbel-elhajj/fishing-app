import 'package:click_and_fish/core/error/exceptions.dart';
import 'package:click_and_fish/core/services/local_storage_service.dart';
import 'package:flutter_appauth/flutter_appauth.dart';
import 'dart:convert';

class AuthenticationService {
  AuthenticationService({
    required this.appAuth,
    required this.localStorageService,
    required this.ssoIssuer,
  });

  final FlutterAppAuth appAuth;
  final LocalStorageService localStorageService;
  final String ssoIssuer;

  static const accessTokenKey = 'accessToken';
  static const refreshTokenKey = 'refreshToken';
  static const idTokenKey = 'idToken';
  static const clientId = 'mobile-app';
  static const redirectUri = 'com.clickandfish.clickandfish:/oauth2redirect';
  static const scopes = ['openid', 'profile', 'email'];

  String? jwt;

  Future<String?> redirectToLogIn() async {
    final result = await appAuth.authorizeAndExchangeCode(
      AuthorizationTokenRequest(
        clientId,
        redirectUri,
        issuer: ssoIssuer,
        discoveryUrl: discoveryUrl,
        scopes: scopes,
      ),
    );

    _saveToken(result);

    return result.accessToken;
  }

  Future<String?> redirectToSignUp() async {
    final result = await appAuth.authorizeAndExchangeCode(
      AuthorizationTokenRequest(
        clientId,
        redirectUri,
        issuer: ssoIssuer,
        discoveryUrl: discoveryUrl,
        scopes: scopes,
        serviceConfiguration: AuthorizationServiceConfiguration(
          authorizationEndpoint: '$ssoIssuer/protocol/openid-connect/registrations',
          tokenEndpoint: '$ssoIssuer/protocol/openid-connect/token',
        ),
      ),
    );

    _saveToken(result);

    return result.accessToken;
  }

  Future<String?> retrieveToken(String code) async {
    final result = await appAuth.token(
      TokenRequest(
        clientId,
        redirectUri,
        issuer: ssoIssuer,
        authorizationCode: code,
        discoveryUrl: discoveryUrl,
        scopes: scopes,
      ),
    );

    _saveToken(result);

    return result.accessToken;
  }

  void _saveToken(TokenResponse tokenResponse) {
    jwt = tokenResponse.accessToken;
    localStorageService.write(accessTokenKey, tokenResponse.accessToken);
    localStorageService.write(refreshTokenKey, tokenResponse.refreshToken);
    localStorageService.write(idTokenKey, tokenResponse.idToken);
  }

  void _deleteToken() {
    jwt = null;
    localStorageService.delete(accessTokenKey);
    localStorageService.delete(refreshTokenKey);
    localStorageService.delete(idTokenKey);
  }

  Map<String, dynamic> _parseJwt(String token) {
    final parts = token.split('.');
    final payload = utf8.decode(base64Url.decode(base64Url.normalize(parts[1])));
    return json.decode(payload);
  }

  bool _isTokenExpired(String accessToken) {
    final decodedToken = _parseJwt(accessToken);
    final exp = decodedToken['exp'];
    final now = DateTime.now().millisecondsSinceEpoch ~/ 1000;
    return exp < now;
  }

  Future<String?> getValidAccessToken() async {
    jwt = await localStorageService.read(accessTokenKey);

    if (jwt != null && _isTokenExpired(jwt!)) {
      await refreshToken();
      jwt = await localStorageService.read(accessTokenKey);
    }

    return jwt;
  }

  Future<void> refreshToken() async {
    String? refreshToken = await localStorageService.read(refreshTokenKey);

    if (refreshToken != null) {
      try {
        final TokenResponse? response = await appAuth.token(
          TokenRequest(
            clientId,
            redirectUri,
            issuer: ssoIssuer,
            refreshToken: refreshToken,
          ),
        );

        if (response != null) {
          _saveToken(response);
          print('refreshed');
        } else {
          print('delete1');
          _deleteToken();
          throw TokenRefreshException();
        }
      } catch (e) {
        print('delete2');
        print(e);
        _deleteToken();
        throw TokenRefreshException();
      }
    } else {
      print('delete3');
      _deleteToken();
      throw RefreshTokenNotFoundException();
    }
  }

  void endSession() {
    _deleteToken();
  }

  void resetToken() {
    _deleteToken();
  }

  String get registrationAuthorizationEndpoint => '$ssoIssuer/protocol/openid-connect/registrations';
  String get tokenEndpoint => '$ssoIssuer/protocol/openid-connect/token';
  String get discoveryUrl => '$ssoIssuer/.well-known/openid-configuration';
}
