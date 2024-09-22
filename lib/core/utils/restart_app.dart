import 'package:click_and_fish/injection_container.dart' as di;
import 'package:flutter/material.dart';
import 'package:flutter_phoenix/flutter_phoenix.dart';
import 'package:get_it/get_it.dart';

void restartApp(BuildContext context) async {
  await GetIt.I.reset();
  await di.init();
  Phoenix.rebirth(context);
}
