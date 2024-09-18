part of 'signup_method_selection_bloc.dart';

class SignupMethodSelectionState extends Equatable {
  const SignupMethodSelectionState();

  @override
  List<Object> get props => [];
}

class SignupMethodSelectionSubmittingChoice extends SignupMethodSelectionState {
  final bool checkedConditions;
  final bool checkedPrivacyPolicy;
  final bool hasRefusedoNewsLetter;

  SignupMethodSelectionSubmittingChoice({
    required this.checkedConditions,
    required this.checkedPrivacyPolicy,
    required this.hasRefusedoNewsLetter,
  });

  SignupMethodSelectionSubmittingChoice copyWith({
    bool? checkedConditions,
    bool? checkedPrivacyPolicy,
    bool? hasRefusedoNewsLetter,
  }) {
    return SignupMethodSelectionSubmittingChoice(
      checkedConditions: checkedConditions ?? this.checkedConditions,
      checkedPrivacyPolicy: checkedPrivacyPolicy ?? this.checkedPrivacyPolicy,
      hasRefusedoNewsLetter: hasRefusedoNewsLetter ?? this.hasRefusedoNewsLetter,
    );
  }

  @override
  List<Object> get props => [checkedConditions, checkedPrivacyPolicy];
}

class SignupMethodSelectionError extends SignupMethodSelectionSubmittingChoice {
  SignupMethodSelectionError({
    required super.checkedConditions,
    required super.checkedPrivacyPolicy,
    required super.hasRefusedoNewsLetter,
  });

  @override
  SignupMethodSelectionError copyWith({
    bool? checkedConditions,
    bool? checkedPrivacyPolicy,
    bool? hasRefusedoNewsLetter,
  }) {
    return SignupMethodSelectionError(
      checkedConditions: checkedConditions ?? this.checkedConditions,
      checkedPrivacyPolicy: checkedPrivacyPolicy ?? this.checkedPrivacyPolicy,
      hasRefusedoNewsLetter: hasRefusedoNewsLetter ?? this.hasRefusedoNewsLetter,
    );
  }
}

class EmailSelectionValid extends SignupMethodSelectionSubmittingChoice {
  EmailSelectionValid({
    required super.checkedConditions,
    required super.checkedPrivacyPolicy,
    required super.hasRefusedoNewsLetter,
  });
}

class SignupMethodSelectionLoading extends SignupMethodSelectionState {}
