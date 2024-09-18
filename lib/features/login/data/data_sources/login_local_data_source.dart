import 'package:click_and_fish/core/services/local_storage_service.dart';

abstract class LoginLocalDataSource {}

class LoginLocalDataSourceImpl implements LoginLocalDataSource {
  LoginLocalDataSourceImpl({required this.service});

  final LocalStorageService service;
}
