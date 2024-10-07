import 'package:flavor/flavor.dart';
import 'package:flutter/material.dart';

Future<void> initFlavor() async {
  Flavor.create(Environment.dev, name: 'STAGING', color: Colors.orange);
}
