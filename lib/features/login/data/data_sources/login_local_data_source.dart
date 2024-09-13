import 'package:click_and_fish/core/services/local_storage_service.dart';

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
