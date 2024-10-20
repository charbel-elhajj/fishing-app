import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:click_and_fish/features/profile/domain/usecases/delete_account.dart';
import 'package:click_and_fish/features/profile/domain/usecases/log_out.dart';
import 'package:equatable/equatable.dart';
import 'package:click_and_fish/core/usecases/usecase.dart';
import 'package:click_and_fish/features/profile/domain/entities/profile.dart';
import 'package:click_and_fish/features/profile/domain/usecases/fetch_profile.dart';

part 'profile_menu_event.dart';
part 'profile_menu_state.dart';

class ProfileMenuBloc extends Bloc<ProfileMenuEvent, ProfileMenuState> {
  ProfileMenuBloc({
    required this.fetchProfile,
    required this.logOut,
    required this.deleteAccount,
  }) : super(ProfileMenuLoading()) {
    on<PageLoaded>(_onPageLoaded);
    on<LogoutButtonPushed>(_onLogoutButtonPushed);
    on<DeleteAccountButtonPushed>(_onDeleteAccountButtonPushed);
  }

  final FetchProfile fetchProfile;
  final LogOut logOut;
  final DeleteAccount deleteAccount;

  FutureOr<void> _onPageLoaded(PageLoaded event, Emitter<ProfileMenuState> emit) async {
    emit(ProfileMenuLoading());
    final result = await fetchProfile(NoParams());

    result.fold(
      (l) => emit(ProfileMenuFailure()),
      (r) => emit(ProfileMenuBrowsing(profile: r)),
    );
  }

  FutureOr<void> _onLogoutButtonPushed(LogoutButtonPushed event, Emitter<ProfileMenuState> emit) async {
    final currentState = state;
    final result = await logOut(NoParams());
    emit(LoggingOut());
    result.fold(
      (l) => emit(currentState),
      (r) => emit(LoggingOut()),
    );
  }

  FutureOr<void> _onDeleteAccountButtonPushed(DeleteAccountButtonPushed event, Emitter<ProfileMenuState> emit) async {
    final currentState = state;
    emit(ProfileMenuLoading());

    final result = await deleteAccount(NoParams());
    result.fold(
      (l) => emit(currentState),
      (r) => emit(AccountDeleted()),
    );
  }
}
