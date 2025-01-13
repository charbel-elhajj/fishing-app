import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:click_and_fish/core/cubits/bottom_navigation_bar_cubit.dart';
import 'package:click_and_fish/core/cubits/redirection_cubit.dart';
import 'package:click_and_fish/core/cubits/user_cubit.dart';
import 'package:click_and_fish/core/entities/user_details.dart';
import 'package:click_and_fish/core/services/authentication_service.dart';
import 'package:click_and_fish/core/usecases/usecase.dart';
import 'package:click_and_fish/features/publish/domain/usecases/check_optional_information.dart';
import 'package:equatable/equatable.dart';

part 'publish_integration_event.dart';
part 'publish_integration_state.dart';

class PublishIntegrationBloc extends Bloc<PublishIntegrationEvent, PublishIntegrationState> {
  PublishIntegrationBloc({
    required this.userCubit,
    required this.checkOptionalInformation,
    required this.redirectionCubit,
    required this.authenticationService,
    required this.bottomNavigationBarCubit,
  }) : super(PublishIntegrationInitial()) {
    on<PageLoaded>(_onPageLoaded);
    _subscription = bottomNavigationBarCubit.stream.listen(_onNavigationBarChanged);
  }

  late final StreamSubscription<BottomNavigationBarState> _subscription;

  final UserCubit userCubit;
  final CheckOptionalInformation checkOptionalInformation;
  final RedirectionCubit redirectionCubit;
  final AuthenticationService authenticationService;
  final BottomNavigationBarCubit bottomNavigationBarCubit;

  FutureOr<void> _onPageLoaded(PageLoaded event, Emitter<PublishIntegrationState> emit) async {
    if (userCubit.state is UserLoggedIn) {
      if (_hasMandatoryInformation) {
        final result = await checkOptionalInformation(NoParams());
        result.fold(
          (l) => _handleOptionalInformationState(_hasOptionalInformation, emit),
          (r) => _handleOptionalInformationState(_hasOptionalInformation || r, emit),
        );
      } else {
        emit(TransitioningToMandatoryInformationForm());
      }
    } else {
      redirectionCubit.restartApp();
    }
  }

  void _handleOptionalInformationState(bool hasPreviouslyAttempted, Emitter<PublishIntegrationState> emit) {
    if (hasPreviouslyAttempted) {
      if (_hasBankInformation) {
        emit(TransitioningToPublishInformation());
      } else {
        emit(TransitioningToPublishInformation());
      }
      emit(PublishIntegrationInitial());
    } else {
      emit(TransitioningToOptionalInformationForm());
    }
  }

  bool get _hasMandatoryInformation =>
      authenticationService.isEmailVerified && _userDetails.hasPhoneNumber && _userDetails.hasBoats;

  bool get _hasOptionalInformation => _userDetails.profilePhoto != null && _userDetails.hasVerifiedIdentity;
  bool get _hasBankInformation => _userDetails.bankInformation != null;
  UserDetails get _userDetails => (userCubit.state as UserLoggedIn).userDetails;

  void _onNavigationBarChanged(BottomNavigationBarState event) {
    if (event is Publish) {
      add(PageLoaded());
    }
  }

  @override
  Future<void> close() {
    _subscription.cancel();
    return super.close();
  }
}
