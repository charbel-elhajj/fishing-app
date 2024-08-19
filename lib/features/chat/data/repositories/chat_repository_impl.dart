import 'package:dartz/dartz.dart';
import 'package:fish_mate/core/error/failures.dart';
import 'package:fish_mate/features/chat/data/data_sources/chat_remote_data_source.dart';
import 'package:fish_mate/features/chat/data/models/chat_model.dart';
import 'package:fish_mate/features/chat/domain/repositories/chat_repository.dart';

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
