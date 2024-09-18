import 'package:click_and_fish/features/chat/domain/entities/chat.dart';
import 'package:json_annotation/json_annotation.dart';

part 'chat_model.g.dart';

@JsonSerializable()
class ChatModel extends Chat {
  ChatModel({required super.id});
}
