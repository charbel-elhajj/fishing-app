part of 'signup_method_selection_bloc.dart';

class SignupMethodSelectionEvent extends Equatable {
  const SignupMethodSelectionEvent();

  @override
  List<Object> get props => [];
}

class EmailSignupButtonPressed extends SignupMethodSelectionEvent {}

class GoogleSignupButtonPressed extends SignupMethodSelectionEvent {}

class ConditionsAgreementToggled extends SignupMethodSelectionEvent {
  final bool value;

  ConditionsAgreementToggled({required this.value});
}

class PrivacyPolicyToggled extends SignupMethodSelectionEvent {
  final bool value;

  PrivacyPolicyToggled({required this.value});
}

class TransitionStarted extends SignupMethodSelectionEvent {}

class Authenticated extends SignupMethodSelectionEvent {}
