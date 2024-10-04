part of 'redirection_cubit.dart';

abstract class RedirectionState extends Equatable {
  const RedirectionState();

  @override
  List<Object> get props => [];
}

final class RedirectionInitial extends RedirectionState {}

final class RestartingApp extends RedirectionState {}
