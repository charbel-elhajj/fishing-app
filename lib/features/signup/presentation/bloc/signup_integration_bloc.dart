import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:click_and_fish/core/usecases/usecase.dart';
import 'package:click_and_fish/features/signup/domain/usecases/retrieve_user.dart';
import 'package:equatable/equatable.dart';

part 'signup_integration_event.dart';
part 'signup_integration_state.dart';

class SignupIntegrationBloc extends Bloc<SignupIntegrationEvent, SignupIntegrationState> {
  SignupIntegrationBloc({
    required this.retrieveUser,
  }) : super(SignupIntegrationInitial()) {
    on<PageLoaded>(_onPageLoaded);
  }

  final RetrieveUser retrieveUser;

  FutureOr<void> _onPageLoaded(PageLoaded event, Emitter<SignupIntegrationState> emit) async {
    final result = await retrieveUser(NoParams());

    result.fold(
      (l) => emit(SignupIntegrationUserRetrievalFailure()),
      (r) => emit(SignupIntegrationUserRetrievalSuccess()),
    );
  }
}
