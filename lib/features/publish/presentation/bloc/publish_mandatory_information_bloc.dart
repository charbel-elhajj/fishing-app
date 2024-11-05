import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:click_and_fish/core/cubits/redirection_cubit.dart';
import 'package:click_and_fish/core/cubits/user_cubit.dart';
import 'package:click_and_fish/core/entities/user_details.dart';
import 'package:click_and_fish/core/services/authentication_service.dart';
import 'package:equatable/equatable.dart';

part 'publish_mandatory_information_event.dart';
part 'publish_mandatory_information_state.dart';

class PublishMandatoryInformationBloc extends Bloc<PublishMandatoryInformationEvent, PublishMandatoryInformationState> {
  PublishMandatoryInformationBloc({
    required this.userCubit,
    required this.redirectionCubit,
    required this.authenticationService,
  }) : super(PublishMandatoryInformationInitial()) {
    on<PageLoaded>(_onPageLoaded);
  }
  final UserCubit userCubit;
  final RedirectionCubit redirectionCubit;
  final AuthenticationService authenticationService;

  FutureOr<void> _onPageLoaded(PageLoaded event, Emitter<PublishMandatoryInformationState> emit) async {
    emit(PublishMandatoryInformationInitial());
    if (userCubit.state is UserLoggedIn) {
      if (_isComplete) {
        emit(TransitionningToIntegrationView());
      } else {
        emit(
          DisplayingMissingInformation(
            emailVerified: authenticationService.isEmailVerified,
            hasPhone: _userDetails.hasPhoneNumber,
            hasBoat: _userDetails.boats.isNotEmpty,
          ),
        );
      }
    } else {
      redirectionCubit.restartApp();
    }
  }

  UserDetails get _userDetails => (userCubit.state as UserLoggedIn).userDetails;
  bool get _isComplete =>
      authenticationService.isEmailVerified && _userDetails.hasPhoneNumber && _userDetails.boats.isNotEmpty;
}
