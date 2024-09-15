import 'package:click_and_fish/core/utils/constants.dart';
import 'package:flutter_appauth/flutter_appauth.dart';
import 'package:url_launcher/url_launcher.dart';

class AuthenticationService {
  AuthenticationService({required this.appAuth});

  final FlutterAppAuth appAuth;

  void redirectToSignUp() async {
    final uri = Uri.parse(registrationUrl);

    launchUrl(uri, mode: LaunchMode.inAppWebView);
  }

  Future<String?> redirectToLogIn() async {
    final result = await appAuth.authorizeAndExchangeCode(
      AuthorizationTokenRequest(
        clientId,
        redirectUri,
        discoveryUrl: discoveryUrl,
        scopes: scopes,
      ),
    );

    return result.accessToken;
  }

  Future<String?> retrieveToken(String code) async {
    final result = await appAuth.token(
      TokenRequest(
        clientId,
        redirectUri,
        authorizationCode: code,
        discoveryUrl: discoveryUrl,
        scopes: scopes,
      ),
    );

    return result.accessToken;
  }
}
