import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:fish_mate/core/usecases/usecase.dart';
import 'package:fish_mate/features/profile/domain/entities/profile.dart';
import 'package:fish_mate/features/profile/domain/usecases/fetch_profile.dart';

part 'profile_menu_event.dart';
part 'profile_menu_state.dart';

class ProfileMenuBloc extends Bloc<ProfileMenuEvent, ProfileMenuState> {
  ProfileMenuBloc({required this.fetchProfile}) : super(ProfileMenuLoading()) {
    on<PageLoaded>(_onPageLoaded);
  }

  final FetchProfile fetchProfile;

  FutureOr<void> _onPageLoaded(PageLoaded event, Emitter<ProfileMenuState> emit) async {
    emit(ProfileMenuLoading());
    final result = await fetchProfile(NoParams());

    result.fold(
      (l) => emit(ProfileMenuFailure()),
      (r) => emit(ProfileMenuBrowsing(profile: r)),
    );
  }
}
