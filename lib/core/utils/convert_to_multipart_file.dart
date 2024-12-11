import 'dart:io';

import 'package:dio/dio.dart';

Future<MultipartFile> convertToMultipartFile(File file) {
  final filePath = file.path;

  return MultipartFile.fromFile(filePath, filename: filePath.split('/').last);
}
