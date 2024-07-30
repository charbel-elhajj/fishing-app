part of 'signup_method_selection_bloc.dart';

class SignupMethodSelectionState extends Equatable {
  const SignupMethodSelectionState();

  @override
  List<Object> get props => [];
}

class SignupMethodSelectionSubmittingChoice extends SignupMethodSelectionState {
  final bool checkedConditions;
  final bool checkedPrivacyPolicy;

  SignupMethodSelectionSubmittingChoice({
    required this.checkedConditions,
    required this.checkedPrivacyPolicy,
  });

  SignupMethodSelectionSubmittingChoice copyWith({
    bool? checkedConditions,
    bool? checkedPrivacyPolicy,
  }) {
    return SignupMethodSelectionSubmittingChoice(
      checkedConditions: checkedConditions ?? this.checkedConditions,
      checkedPrivacyPolicy: checkedPrivacyPolicy ?? this.checkedPrivacyPolicy,
    );
  }

  @override
  List<Object> get props => [checkedConditions, checkedPrivacyPolicy];

  @override
  String toString() {
    final map = {
      'checkedConditions': checkedConditions,
      'checkedPrivacyPolicy': checkedPrivacyPolicy,
    };
    return 'result: $map';
  }
}

class SignupMethodSelectionError extends SignupMethodSelectionSubmittingChoice {
  SignupMethodSelectionError({required super.checkedConditions, required super.checkedPrivacyPolicy});

  @override
  SignupMethodSelectionError copyWith({
    bool? checkedConditions,
    bool? checkedPrivacyPolicy,
  }) {
    return SignupMethodSelectionError(
      checkedConditions: checkedConditions ?? this.checkedConditions,
      checkedPrivacyPolicy: checkedPrivacyPolicy ?? this.checkedPrivacyPolicy,
    );
  }
}

class EmailSelectionValid extends SignupMethodSelectionSubmittingChoice {
  EmailSelectionValid({required super.checkedConditions, required super.checkedPrivacyPolicy});
}
