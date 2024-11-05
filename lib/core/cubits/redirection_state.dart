part of 'redirection_cubit.dart';

abstract class RedirectionState extends Equatable {
  const RedirectionState();

  @override
  List<Object> get props => [];
}

final class RedirectionInitial extends RedirectionState {}

final class RestartingApp extends RedirectionState {}

final class NavigatingToView extends RedirectionState {
  final String route;
  final dynamic arguments;
  final void Function(Object? result)? onPop;

  NavigatingToView({required this.route, required this.arguments, required this.onPop});

  @override
  List<Object> get props => [route, arguments];
}
