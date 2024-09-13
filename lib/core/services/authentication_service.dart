import 'package:click_and_fish/core/utils/constants.dart';
import 'package:flutter_appauth/flutter_appauth.dart';

class AuthenticationService {
  AuthenticationService({required this.appAuth});

  final FlutterAppAuth appAuth;

  Future<String?> redirectToSignUp() async {
    final result = await appAuth.authorizeAndExchangeCode(
      AuthorizationTokenRequest(
        clientId,
        redirectUri,
        discoveryUrl: discoveryUrl,
        scopes: ['openid', 'profile', 'email'],
      ),
    );

    return result.accessToken;
  }
}
