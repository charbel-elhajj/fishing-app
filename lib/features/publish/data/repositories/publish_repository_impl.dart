import 'package:fish_mate/features/publish/data/data_sources/publish_remote_data_source.dart';
import 'package:fish_mate/features/publish/domain/repositories/publish_repository.dart';

class PublishRepositoryImpl implements PublishRepository {
  final PublishRemoteDataSource remoteDataSource;

  PublishRepositoryImpl({required this.remoteDataSource});
}
