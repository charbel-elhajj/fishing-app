import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:click_and_fish/core/cubits/settings_cubit.dart';
import 'package:click_and_fish/core/cubits/user_cubit.dart';
import 'package:click_and_fish/core/usecases/usecase.dart';
import 'package:click_and_fish/features/signup/domain/usecases/retrieve_user_details.dart';
import 'package:equatable/equatable.dart';

part 'signup_integration_event.dart';
part 'signup_integration_state.dart';

class SignupIntegrationBloc extends Bloc<SignupIntegrationEvent, SignupIntegrationState> {
  SignupIntegrationBloc({
    required this.userCubit,
    required this.settingsCubit,
    required this.retrieveUserDetails,
  }) : super(SignupIntegrationInitial()) {
    on<PageLoaded>(_onPageLoaded);
  }

  final RetrieveUserDetails retrieveUserDetails;
  final UserCubit userCubit;
  final SettingsCubit settingsCubit;

  FutureOr<void> _onPageLoaded(PageLoaded event, Emitter<SignupIntegrationState> emit) async {
    final result = await retrieveUserDetails(NoParams());

    result.fold(
      (l) {
        userCubit.startSignup();
        emit(SignupIntegrationUserRetrievalFailure());
      },
      (r) {
        userCubit.signin(r);
        settingsCubit.updateSettings(settingsCubit.state.copyWith(language: r.language, country: r.country));
        emit(SignupIntegrationUserRetrievalSuccess());
      },
    );
  }
}
