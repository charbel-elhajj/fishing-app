import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:click_and_fish/core/cubits/redirection_cubit.dart';
import 'package:click_and_fish/core/cubits/user_cubit.dart';
import 'package:click_and_fish/core/entities/user_details.dart';
import 'package:click_and_fish/core/services/authentication_service.dart';
import 'package:equatable/equatable.dart';

part 'publish_integration_event.dart';
part 'publish_integration_state.dart';

class PublishIntegrationBloc extends Bloc<PublishIntegrationEvent, PublishIntegrationState> {
  PublishIntegrationBloc({
    required this.userCubit,
    required this.redirectionCubit,
    required this.authenticationService,
  }) : super(PublishIntegrationInitial()) {
    on<PageLoaded>(_onPageLoaded);
  }

  final UserCubit userCubit;
  final RedirectionCubit redirectionCubit;
  final AuthenticationService authenticationService;

  FutureOr<void> _onPageLoaded(PageLoaded event, Emitter<PublishIntegrationState> emit) {
    if (userCubit.state is UserLoggedIn) {
      if (_hasMandatoryInformation) {
        if (_hasOptionalInformation) {
          if (_hasBankInformation) {
            emit(TransitionningToPublishInformation());
          } else {
            // TODO: replace by actual redirection
            emit(TransitionningToPublishInformation());
            // emit(TransitionningToBankInformationForm());
          }
        } else {
          emit(TransitionningToOptionalInformationForm());
        }
      } else {
        emit(TransitionningToMandatoryInformationForm());
      }
    } else {
      redirectionCubit.restartApp();
    }
  }

  bool get _hasMandatoryInformation =>
      authenticationService.isEmailVerified && _userDetails.hasPhoneNumber && _userDetails.boats.isNotEmpty;

  bool get _hasOptionalInformation => _userDetails.profilePhoto != null && _userDetails.hasVerifiedIdentity;
  bool get _hasBankInformation => _userDetails.bankInformation != null;
  UserDetails get _userDetails => (userCubit.state as UserLoggedIn).userDetails;
}
