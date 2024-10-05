part of 'connection_bloc.dart';

class ConnectionState extends Equatable {
  const ConnectionState();

  @override
  List<Object> get props => [];
}

class ConnectionInitial extends ConnectionState {}

class Transitionning extends ConnectionInitial {}
