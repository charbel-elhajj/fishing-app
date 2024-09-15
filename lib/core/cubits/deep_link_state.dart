part of 'deep_link_cubit.dart';

abstract class DeepLinkState extends Equatable {
  @override
  List<Object?> get props => [];
}

class DeepLinkInitial extends DeepLinkState {}

class DeepLinkReceived extends DeepLinkState {}

class AuthDeepLinkReceived extends DeepLinkReceived {
  final String code;

  AuthDeepLinkReceived(this.code);

  @override
  List<Object?> get props => [code];
}
