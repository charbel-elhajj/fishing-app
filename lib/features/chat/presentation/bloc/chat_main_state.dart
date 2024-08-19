part of 'chat_main_bloc.dart';

class ChatMainState extends Equatable {
  const ChatMainState();

  @override
  List<Object> get props => [];
}

class ChatMainLoading extends ChatMainState {}

class ChatMainSuccess extends ChatMainState {}

class ChatMainFailure extends ChatMainState {}
