import 'package:click_and_fish/core/services/flavor_service.dart';
import 'package:click_and_fish/fishmate_observer.dart';
import 'package:flutter/material.dart';
import 'package:click_and_fish/injection_container.dart' as di;
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

Future<void> launchInitialSetup() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  await initFlavor();
  Bloc.observer = FishMateObserver();
  await dotenv.load(fileName: '.env.staging');
  await di.init();
}
