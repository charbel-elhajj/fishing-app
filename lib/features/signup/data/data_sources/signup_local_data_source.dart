import 'package:click_and_fish/core/services/local_storage_service.dart';

abstract class SignupLocalDataSource {}

class SignupLocalDataSourceImpl implements SignupLocalDataSource {
  SignupLocalDataSourceImpl({required this.service});

  final LocalStorageService service;
}
