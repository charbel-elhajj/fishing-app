import 'package:click_and_fish/core/error/exceptions.dart';
import 'package:click_and_fish/core/services/local_storage_service.dart';
import 'package:click_and_fish/core/utils/constants.dart';
import 'package:flutter_appauth/flutter_appauth.dart';
import 'package:url_launcher/url_launcher.dart';
import 'dart:convert';

class AuthenticationService {
  AuthenticationService({
    required this.appAuth,
    required this.localStorageService,
  });

  final FlutterAppAuth appAuth;
  final LocalStorageService localStorageService;

  static const accessTokenKey = 'accessToken';
  static const refreshTokenKey = 'refreshToken';
  static const idTokenKey = 'idToken';
  String? jwt;

  void redirectToSignUp() async {
    final uri = Uri.parse(registrationUrl);

    launchUrl(uri, mode: LaunchMode.inAppWebView);
  }

  Future<String?> redirectToLogIn() async {
    final result = await appAuth.authorizeAndExchangeCode(
      AuthorizationTokenRequest(
        clientId,
        redirectUri,
        issuer: issuer,
        discoveryUrl: discoveryUrl,
        scopes: scopes,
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
        issuer: issuer,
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
            issuer: issuer,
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

  Future<void> endSession() async {
    final response = await appAuth.endSession(
      EndSessionRequest(
        issuer: issuer,
        discoveryUrl: discoveryUrl,
      ),
    );
    print(response.state);
    _deleteToken();
  }
}
