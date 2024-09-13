import 'package:dartz/dartz.dart';
import 'package:click_and_fish/core/error/failures.dart';
import 'package:click_and_fish/features/chat/domain/entities/chat.dart';

abstract class ChatRepository {
  Future<Either<Failure, List<Chat>>> fetchChats();
}
