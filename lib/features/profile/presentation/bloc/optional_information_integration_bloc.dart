import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:click_and_fish/core/cubits/user_cubit.dart';
import 'package:click_and_fish/core/entities/user_details.dart';
import 'package:click_and_fish/core/usecases/usecase.dart';
import 'package:click_and_fish/features/signup/domain/usecases/retrieve_user_details.dart';
import 'package:equatable/equatable.dart';

part 'optional_information_integration_event.dart';
part 'optional_information_integration_state.dart';

class OptionalInformationIntegrationBloc
    extends Bloc<OptionalInformationIntegrationEvent, OptionalInformationIntegrationState> {
  OptionalInformationIntegrationBloc({
    required this.userCubit,
    required this.retrieveUserDetails,
  }) : super(OptionalInformationIntegrationInitial()) {
    on<PageLoaded>(_onPageLoaded);
  }

  final UserCubit userCubit;
  final RetrieveUserDetails retrieveUserDetails;

  FutureOr<void> _onPageLoaded(PageLoaded event, Emitter<OptionalInformationIntegrationState> emit) async {
    final result = await retrieveUserDetails(NoParams());
    result.fold(
      (l) => null,
      (r) => _handleUser(r, emit),
    );
  }

  void _handleUser(UserDetails userDetails, Emitter<OptionalInformationIntegrationState> emit) {
    if (_userDetails.profilePhoto == null) {
      emit(TransitioningToProfilePicture());
    } else if (!_userDetails.hasVerifiedIdentity) {
      emit(TransitioningToIdVerification());
    } else {
      emit(InfoComplete());
    }
  }

  UserDetails get _userDetails => (userCubit.state as UserLoggedIn).userDetails;
}
