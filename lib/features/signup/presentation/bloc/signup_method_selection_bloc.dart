import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'signup_method_selection_event.dart';
part 'signup_method_selection_state.dart';

class SignupMethodSelectionBloc extends Bloc<SignupMethodSelectionEvent, SignupMethodSelectionState> {
  SignupMethodSelectionBloc()
      : super(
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

  FutureOr<void> _onEmailSignupButtonPressed(
    EmailSignupButtonPressed event,
    Emitter<SignupMethodSelectionState> emit,
  ) {
    final currentState = state as SignupMethodSelectionSubmittingChoice;
    final checkedConditions = currentState.checkedConditions;
    final checkedPrivacyPolicy = currentState.checkedPrivacyPolicy;
    if (checkedConditions && checkedPrivacyPolicy) {
      emit(EmailSelectionValid(
        checkedConditions: checkedConditions,
        checkedPrivacyPolicy: checkedPrivacyPolicy,
      ));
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
