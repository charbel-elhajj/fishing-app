import 'package:click_and_fish/app.dart';
import 'package:click_and_fish/initial_setup.dart';
import 'package:flutter/material.dart';

void main() async {
  await launchInitialSetup();

  runApp(const App());
}
