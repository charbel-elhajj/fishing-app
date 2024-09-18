import 'package:dartz/dartz.dart';
import 'package:click_and_fish/core/error/failures.dart';
import 'package:click_and_fish/core/usecases/usecase.dart';
import 'package:click_and_fish/features/chat/domain/entities/chat.dart';
import 'package:click_and_fish/features/chat/domain/repositories/chat_repository.dart';

class FetchChats extends UseCase<List<Chat>, NoParams> {
  FetchChats({required this.repository});

  final ChatRepository repository;

  @override
  Future<Either<Failure, List<Chat>>> call(NoParams params) {
    return repository.fetchChats();
  }
}
