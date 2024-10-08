import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:app_links/app_links.dart';

part 'deep_link_state.dart';

// Define the Cubit
class DeepLinkCubit extends Cubit<DeepLinkState> {
  final AppLinks _appLinks = AppLinks();

  DeepLinkCubit() : super(DeepLinkInitial()) {
    _initialize();
  }

  void _initialize() {
    _listenForDeeplinks();
    _listenForAppStartWithDeeplink();
  }

  void _listenForDeeplinks() {
    _appLinks.uriLinkStream.listen((Uri uri) {});
  }

  void _listenForAppStartWithDeeplink() {
    _appLinks.getInitialLink().then((Uri? uri) {
      if (uri != null) {}
    });
  }
}
