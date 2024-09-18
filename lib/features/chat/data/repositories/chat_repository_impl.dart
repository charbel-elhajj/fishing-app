import 'package:dartz/dartz.dart';
import 'package:click_and_fish/core/error/failures.dart';
import 'package:click_and_fish/features/chat/data/data_sources/chat_remote_data_source.dart';
import 'package:click_and_fish/features/chat/data/models/chat_model.dart';
import 'package:click_and_fish/features/chat/domain/repositories/chat_repository.dart';

class ChatRepositoryImpl implements ChatRepository {
  final ChatRemoteDataSource remoteDataSource;

  ChatRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<ChatModel>>> fetchChats() async {
    try {
      final result = await remoteDataSource.fetchChats();

      return Right(result);
    } on Exception catch (_) {
      return Left(ServerFailure());
    }
  }
}
