import 'package:fish_mate/core/services/local_storage_service.dart';

abstract class LoginLocalDataSource {
  Future<void> updateToken(String token);
}

class LoginLocalDataSourceImpl implements LoginLocalDataSource {
  LoginLocalDataSourceImpl({required this.service});

  final LocalStorageService service;

  @override
  Future<void> updateToken(String token) {
    return service.write(LocalStorageService.tokenKey, token);
  }
}
