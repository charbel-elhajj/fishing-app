part of 'user_cubit.dart';

class UserState extends Equatable {
  const UserState();

  @override
  List<Object> get props => [];
}

class UserInitial extends UserState {}

class UserLoggedIn extends UserState {
  final User user;

  UserLoggedIn({required this.user});

  @override
  List<Object> get props => [user];
}

class UserSigningUp extends UserState {
  final UserRequest user;

  UserSigningUp({required this.user});
  @override
  List<Object> get props => [user];
}
