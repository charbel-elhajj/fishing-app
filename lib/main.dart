import 'package:click_and_fish/app.dart';
import 'package:click_and_fish/initial_setup.dart';
import 'package:flutter/material.dart';
import 'package:flutter_phoenix/flutter_phoenix.dart';

void main() async {
  await launchInitialSetup();

  runApp(Phoenix(child: const App()));
}
