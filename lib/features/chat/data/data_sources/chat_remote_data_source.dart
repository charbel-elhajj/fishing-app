import 'package:click_and_fish/core/services/http_client_service.dart';
import 'package:click_and_fish/features/chat/data/models/chat_model.dart';

abstract class ChatRemoteDataSource {
  Future<List<ChatModel>> fetchChats();
}

class ChatRemoteDataSourceImpl implements ChatRemoteDataSource {
  final HttpClientService client;

  ChatRemoteDataSourceImpl({required this.client});

  @override
  Future<List<ChatModel>> fetchChats() async {
    await Future.delayed(const Duration(seconds: 1));

    return [];
  }
}
