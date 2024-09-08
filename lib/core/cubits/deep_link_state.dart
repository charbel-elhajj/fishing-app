part of 'deep_link_cubit.dart';

abstract class DeepLinkState extends Equatable {
  @override
  List<Object?> get props => [];
}

class DeepLinkInitial extends DeepLinkState {}

class DeepLinkReceived extends DeepLinkState {
  final String? code;

  DeepLinkReceived(this.code);

  @override
  List<Object?> get props => [code];
}
