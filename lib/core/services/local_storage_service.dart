import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class LocalStorageService {
  LocalStorageService() : this.flutterSecureStorage = FlutterSecureStorage();

  final FlutterSecureStorage flutterSecureStorage;
  static const tokenKey = 'token';

  Future<String?> read(String key) => flutterSecureStorage.read(key: key);

  Future<void> write(String key, String? value) => flutterSecureStorage.write(key: key, value: value);

  Future<void> delete(String key) => flutterSecureStorage.delete(key: key);

  Future<void> deleteAll() => flutterSecureStorage.deleteAll();
}
