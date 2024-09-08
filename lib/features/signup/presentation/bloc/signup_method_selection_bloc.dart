import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:fish_mate/core/cubits/deep_link_cubit.dart';
import 'package:fish_mate/core/services/authentication_service.dart';
import 'package:fish_mate/core/usecases/usecase.dart';
import 'package:fish_mate/features/signup/domain/usecases/retrieve_token.dart';

part 'signup_method_selection_event.dart';
part 'signup_method_selection_state.dart';

class SignupMethodSelectionBloc extends Bloc<SignupMethodSelectionEvent, SignupMethodSelectionState> {
  SignupMethodSelectionBloc({
    required this.authenticationService,
    required this.deepLinkCubit,
    required this.retrieveToken,
  }) : super(
          SignupMethodSelectionSubmittingChoice(
            checkedConditions: false,
            checkedPrivacyPolicy: false,
          ),
        ) {
    on<EmailSignupButtonPressed>(_onEmailSignupButtonPressed);
    on<ConditionsAgreementToggled>(_onConditionsAgreementToggled);
    on<PrivacyPolicyToggled>(_onPrivacyPolicyToggled);
    on<TransitionStarted>(_onTransitionStarted);
  }

  final AuthenticationService authenticationService;
  final DeepLinkCubit deepLinkCubit;
  final RetrieveToken retrieveToken;

  FutureOr<void> _onEmailSignupButtonPressed(
    EmailSignupButtonPressed event,
    Emitter<SignupMethodSelectionState> emit,
  ) async {
    final currentState = state as SignupMethodSelectionSubmittingChoice;
    final checkedConditions = currentState.checkedConditions;
    final checkedPrivacyPolicy = currentState.checkedPrivacyPolicy;
    if (checkedConditions && checkedPrivacyPolicy) {
      final result = await retrieveToken(NoParams());

      result.fold(
        (l) => null,
        (r) => emit(EmailSelectionValid(checkedConditions: true, checkedPrivacyPolicy: true)),
      );
    } else {
      emit(SignupMethodSelectionError(
        checkedConditions: checkedConditions,
        checkedPrivacyPolicy: checkedPrivacyPolicy,
      ));
    }
  }

  FutureOr<void> _onConditionsAgreementToggled(
    ConditionsAgreementToggled event,
    Emitter<SignupMethodSelectionState> emit,
  ) {
    final currentState = state as SignupMethodSelectionSubmittingChoice;
    emit(currentState.copyWith(checkedConditions: event.value));
  }

  FutureOr<void> _onPrivacyPolicyToggled(
    PrivacyPolicyToggled event,
    Emitter<SignupMethodSelectionState> emit,
  ) {
    final currentState = state as SignupMethodSelectionSubmittingChoice;
    emit(currentState.copyWith(checkedPrivacyPolicy: event.value));
  }

  FutureOr<void> _onTransitionStarted(
    TransitionStarted event,
    Emitter<SignupMethodSelectionState> emit,
  ) {
    if (state is EmailSelectionValid) {
      emit(SignupMethodSelectionSubmittingChoice(checkedConditions: true, checkedPrivacyPolicy: true));
    }
  }
}
