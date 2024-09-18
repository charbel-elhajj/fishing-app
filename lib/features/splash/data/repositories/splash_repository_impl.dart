import 'package:click_and_fish/features/splash/data/data_sources/splash_remote_data_source.dart';
import 'package:click_and_fish/features/splash/domain/repositories/splash_repository.dart';

class SplashRepositoryImpl implements SplashRepository {
  final SplashRemoteDataSource remoteDataSource;

  SplashRepositoryImpl({required this.remoteDataSource});
}
