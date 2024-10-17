part of 'profile_menu_bloc.dart';

class ProfileMenuEvent extends Equatable {
  const ProfileMenuEvent();

  @override
  List<Object> get props => [];
}

class PageLoaded extends ProfileMenuEvent {}

class LogoutButtonPushed extends ProfileMenuEvent {}

class DeleteAccountButtonPushed extends ProfileMenuEvent {}
