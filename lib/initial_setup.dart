import 'package:fish_mate/fishmate_observer.dart';
import 'package:flutter/material.dart';
import 'package:fish_mate/injection_container.dart' as di;
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

Future<void> launchInitialSetup() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  Bloc.observer = FishMateObserver();
  await di.init();
}
