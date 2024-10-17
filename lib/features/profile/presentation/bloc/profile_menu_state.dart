part of 'profile_menu_bloc.dart';

class ProfileMenuState extends Equatable {
  const ProfileMenuState();

  @override
  List<Object> get props => [];
}

final class ProfileMenuLoading extends ProfileMenuState {}

final class ProfileMenuBrowsing extends ProfileMenuState {
  final Profile profile;

  ProfileMenuBrowsing({required this.profile});
}

final class ProfileMenuFailure extends ProfileMenuState {}

final class LoggingOut extends ProfileMenuState {}

final class AccountDeleted extends ProfileMenuState {}
