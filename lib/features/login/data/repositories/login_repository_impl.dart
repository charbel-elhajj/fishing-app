import 'package:click_and_fish/features/login/data/data_sources/login_local_data_source.dart';
import 'package:click_and_fish/features/login/data/data_sources/login_remote_data_source.dart';
import 'package:click_and_fish/features/login/domain/repositories/login_repository.dart';

class LoginRepositoryImpl implements LoginRepository {
  final LoginRemoteDataSource remoteDataSource;
  final LoginLocalDataSource localDataSource;

  LoginRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });
}
