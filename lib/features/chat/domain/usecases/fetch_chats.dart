import 'package:dartz/dartz.dart';
import 'package:fish_mate/core/error/failures.dart';
import 'package:fish_mate/core/usecases/usecase.dart';
import 'package:fish_mate/features/chat/domain/entities/chat.dart';
import 'package:fish_mate/features/chat/domain/repositories/chat_repository.dart';

class FetchChats extends UseCase<List<Chat>, NoParams> {
  FetchChats({required this.repository});

  final ChatRepository repository;

  @override
  Future<Either<Failure, List<Chat>>> call(NoParams params) {
    return repository.fetchChats();
  }
}
