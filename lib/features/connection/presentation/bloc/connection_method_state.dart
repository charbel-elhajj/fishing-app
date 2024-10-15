part of 'connection_method_bloc.dart';

class ConnectionMethodState extends Equatable {
  const ConnectionMethodState();

  @override
  List<Object> get props => [];
}

class ConnectionLoading extends ConnectionMethodState {}

class Transitionning extends ConnectionMethodState {}

class ConnectionMethodInitial extends ConnectionMethodState {
  final String action;

  ConnectionMethodInitial({required this.action});

  @override
  List<Object> get props => [action];
}
