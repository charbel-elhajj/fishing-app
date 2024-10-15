part of 'connection_method_bloc.dart';

class ConnectionMethodEvent extends Equatable {
  const ConnectionMethodEvent();

  @override
  List<Object> get props => [];
}

class PageLoaded extends ConnectionMethodEvent {
  final String action;

  PageLoaded(this.action);

  @override
  List<Object> get props => [action];
}

class EmailButtonPushed extends ConnectionMethodEvent {}

class GoogleButtonPushed extends ConnectionMethodEvent {}

class FacebookButtonPushed extends ConnectionMethodEvent {}
