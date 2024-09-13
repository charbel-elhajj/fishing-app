import 'package:click_and_fish/core/services/local_storage_service.dart';

abstract class SignupLocalDataSource {
  Future<void> updateToken(String token);
}

class SignupLocalDataSourceImpl implements SignupLocalDataSource {
  SignupLocalDataSourceImpl({required this.service});

  final LocalStorageService service;

  @override
  Future<void> updateToken(String token) {
    return service.write(LocalStorageService.tokenKey, token);
  }
}
