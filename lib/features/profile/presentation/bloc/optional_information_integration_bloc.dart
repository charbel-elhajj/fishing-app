import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:click_and_fish/core/cubits/user_cubit.dart';
import 'package:click_and_fish/core/entities/user_details.dart';
import 'package:equatable/equatable.dart';

part 'optional_information_integration_event.dart';
part 'optional_information_integration_state.dart';

class OptionalInformationIntegrationBloc
    extends Bloc<OptionalInformationIntegrationEvent, OptionalInformationIntegrationState> {
  OptionalInformationIntegrationBloc({
    required this.userCubit,
  }) : super(OptionalInformationIntegrationInitial()) {
    on<PageLoaded>(_onPageLoaded);
  }

  final UserCubit userCubit;

  FutureOr<void> _onPageLoaded(PageLoaded event, Emitter<OptionalInformationIntegrationState> emit) {
    if (_userDetails.profilePhoto == null) {
      emit(TransitionningToProfilePicture());
    } else if (!_userDetails.hasVerifiedIdentity) {
      emit(TransitionningToIdVerification());
    } else {
      emit(InfoComplete());
    }
  }

  UserDetails get _userDetails => (userCubit.state as UserLoggedIn).userDetails;
}
