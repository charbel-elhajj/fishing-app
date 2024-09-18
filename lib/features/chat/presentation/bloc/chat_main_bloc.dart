import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:click_and_fish/core/usecases/usecase.dart';
import 'package:click_and_fish/features/chat/domain/usecases/fetch_chats.dart';

part 'chat_main_event.dart';
part 'chat_main_state.dart';

class ChatMainBloc extends Bloc<ChatMainEvent, ChatMainState> {
  ChatMainBloc({required this.fetchChats}) : super(ChatMainLoading()) {
    on<PageLoaded>(_onPageLoaded);
  }

  final FetchChats fetchChats;

  FutureOr<void> _onPageLoaded(PageLoaded event, Emitter<ChatMainState> emit) async {
    emit(ChatMainLoading());
    final result = await fetchChats(NoParams());

    result.fold(
      (l) => emit(ChatMainFailure()),
      (r) => emit(ChatMainSuccess()),
    );
  }
}
