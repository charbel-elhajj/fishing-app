import 'package:dartz/dartz.dart';
import 'package:fish_mate/core/error/failures.dart';
import 'package:fish_mate/features/chat/domain/entities/chat.dart';

abstract class ChatRepository {
  Future<Either<Failure, List<Chat>>> fetchChats();
}
