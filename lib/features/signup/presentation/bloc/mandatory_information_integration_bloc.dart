import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:click_and_fish/core/cubits/user_cubit.dart';
import 'package:click_and_fish/core/entities/user_details.dart';
import 'package:click_and_fish/core/services/authentication_service.dart';
import 'package:click_and_fish/core/usecases/usecase.dart';
import 'package:click_and_fish/features/signup/domain/usecases/retrieve_user_details.dart';
import 'package:equatable/equatable.dart';

part 'mandatory_information_integration_event.dart';
part 'mandatory_information_integration_state.dart';

class MandatoryInformationIntegrationBloc
    extends Bloc<MandatoryInformationIntegrationEvent, MandatoryInformationIntegrationState> {
  MandatoryInformationIntegrationBloc({
    required this.authenticationService,
    required this.retrieveUserDetails,
    required this.userCubit,
  }) : super(MandatoryInformationIntegrationInitial()) {
    on<PageLoaded>(_onPageLoaded);
  }

  final AuthenticationService authenticationService;
  final RetrieveUserDetails retrieveUserDetails;
  final UserCubit userCubit;

  FutureOr<void> _onPageLoaded(PageLoaded event, Emitter<MandatoryInformationIntegrationState> emit) async {
    final result = await retrieveUserDetails(NoParams());
    result.fold(
      (l) => null,
      (r) => _handleUser(r, emit),
    );
  }

  void _handleUser(UserDetails userDetails, Emitter<MandatoryInformationIntegrationState> emit) {
    if (!authenticationService.isEmailVerified) {
      emit(TransitioningToEmail());
    } else if (!userDetails.hasPhoneNumber) {
      emit(TransitioningToPhone());
    } else if (!userDetails.hasBoats) {
      emit(TransitioningToBoat());
    } else {
      emit(InfoComplete());
    }
  }
}
