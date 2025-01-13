import 'dart:math';

import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:flutter/material.dart';

class FileLength {
  final int length;
  final String unit;
  static const suffixes = ['B', 'KB', 'MB', 'GB', 'TB'];

  FileLength({required this.length, required this.unit});

  factory FileLength.formatBytes(int bytes) {
    if (bytes <= 0) {
      return FileLength(length: 0, unit: 'B');
    }

    var i = (log(bytes) / log(1024)).floor();
    final length = (bytes / pow(1024, i)).ceil();
    return FileLength(length: length, unit: suffixes[i]);
  }

  String tr(BuildContext context) {
    final displayUnit = 'file_length.$unit'.tr(context);
    return '$length $displayUnit';
  }
}
