import 'package:click_and_fish/app.dart';
import 'package:flutter/material.dart';

Widget testableWidgetFactory(Widget child) {
  return App(home: child);
}
