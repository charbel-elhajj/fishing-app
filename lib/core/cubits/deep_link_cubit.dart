import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:app_links/app_links.dart';
import 'package:url_launcher/url_launcher.dart';

part 'deep_link_state.dart';

// Define the Cubit
class DeepLinkCubit extends Cubit<DeepLinkState> {
  final AppLinks _appLinks = AppLinks();

  DeepLinkCubit() : super(DeepLinkInitial()) {
    _initialize();
  }

  void _initialize() {
    // Listen for deep links
    _appLinks.uriLinkStream.listen((Uri uri) {
      if (!isClosed) {
        if (uri.path.contains('oauth2redirect')) {
          final code = uri.queryParameters['code'];
          emit(AuthDeepLinkReceived(code ?? ''));
          closeInAppWebView();
        }
      }
    });

    // Handle initial deep link if the app was launched via a deep link
    _appLinks.getInitialLink().then((Uri? uri) {
      if (uri != null) {}
    });
  }
}
