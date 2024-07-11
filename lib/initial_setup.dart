import 'package:flutter/material.dart';
import 'package:fish_mate/injection_container.dart' as di;
import 'package:flutter/services.dart';

Future<void> launchInitialSetup() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  await di.init();
}
