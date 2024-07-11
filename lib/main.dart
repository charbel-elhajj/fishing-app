import 'package:fish_mate/app.dart';
import 'package:fish_mate/initial_setup.dart';
import 'package:flutter/material.dart';

void main() async {
  await launchInitialSetup();

  runApp(const App());
}
