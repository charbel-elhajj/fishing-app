import 'dart:async';

import 'package:bloc/bloc.dart';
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
  }) : super(ProfileMenuLoading()) {
    on<PageLoaded>(_onPageLoaded);
    on<LogoutButtonPushed>(_onLogoutButtonPushed);
  }

  final FetchProfile fetchProfile;
  final LogOut logOut;

  FutureOr<void> _onPageLoaded(PageLoaded event, Emitter<ProfileMenuState> emit) async {
    emit(ProfileMenuLoading());
    final result = await fetchProfile(NoParams());

    result.fold(
      (l) => emit(ProfileMenuFailure()),
      (r) => emit(ProfileMenuBrowsing(profile: r)),
    );
  }

  FutureOr<void> _onLogoutButtonPushed(LogoutButtonPushed event, Emitter<ProfileMenuState> emit) async {
    await logOut(NoParams());
    emit(LoggingOut());
  }
}
