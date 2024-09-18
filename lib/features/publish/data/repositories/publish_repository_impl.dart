import 'package:click_and_fish/features/publish/data/data_sources/publish_remote_data_source.dart';
import 'package:click_and_fish/features/publish/domain/repositories/publish_repository.dart';

class PublishRepositoryImpl implements PublishRepository {
  final PublishRemoteDataSource remoteDataSource;

  PublishRepositoryImpl({required this.remoteDataSource});
}
