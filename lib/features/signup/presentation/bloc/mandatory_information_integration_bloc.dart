import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:click_and_fish/core/cubits/user_cubit.dart';
import 'package:click_and_fish/core/entities/user_details.dart';
import 'package:click_and_fish/core/services/authentication_service.dart';
import 'package:equatable/equatable.dart';

part 'mandatory_information_integration_event.dart';
part 'mandatory_information_integration_state.dart';

class MandatoryInformationIntegrationBloc
    extends Bloc<MandatoryInformationIntegrationEvent, MandatoryInformationIntegrationState> {
  MandatoryInformationIntegrationBloc({
    required this.authenticationService,
    required this.userCubit,
  }) : super(MandatoryInformationIntegrationInitial()) {
    on<PageLoaded>(_onPageLoaded);
  }

  final AuthenticationService authenticationService;
  final UserCubit userCubit;

  FutureOr<void> _onPageLoaded(PageLoaded event, Emitter<MandatoryInformationIntegrationState> emit) {
    if (!authenticationService.isEmailVerified) {
      emit(TransitionningToEmail());
    } else if (!_userDetails.hasPhoneNumber) {
      emit(TransitionningToPhone());
    } else if (_userDetails.boats.isEmpty) {
      emit(TransitionningToBoat());
    } else {
      emit(InfoComplete());
    }
  }

  UserDetails get _userDetails => (userCubit.state as UserLoggedIn).userDetails;
}
