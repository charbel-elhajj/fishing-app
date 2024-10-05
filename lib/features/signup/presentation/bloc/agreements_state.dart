part of 'agreements_bloc.dart';

class AgreementsState extends Equatable {
  const AgreementsState();

  @override
  List<Object> get props => [];
}

class Transitionning extends AgreementsState {}

class AgreementsSubmittingChoice extends AgreementsState {
  final bool hasRefusedNewsLetter;
  final bool checkedConditions;
  final bool checkedPrivacyPolicy;

  AgreementsSubmittingChoice({
    this.hasRefusedNewsLetter = false,
    this.checkedConditions = false,
    this.checkedPrivacyPolicy = false,
  });

  AgreementsSubmittingChoice copyWith({
    bool? hasRefusedNewsLetter,
    bool? checkedConditions,
    bool? checkedPrivacyPolicy,
  }) {
    return AgreementsSubmittingChoice(
      hasRefusedNewsLetter: hasRefusedNewsLetter ?? this.hasRefusedNewsLetter,
      checkedConditions: checkedConditions ?? this.checkedConditions,
      checkedPrivacyPolicy: checkedPrivacyPolicy ?? this.checkedPrivacyPolicy,
    );
  }

  @override
  List<Object> get props => [hasRefusedNewsLetter, checkedConditions, checkedPrivacyPolicy];
}

class AgreementsMissing extends AgreementsSubmittingChoice {
  AgreementsMissing({
    super.hasRefusedNewsLetter = false,
    super.checkedConditions = false,
    super.checkedPrivacyPolicy = false,
  });

  AgreementsMissing copyWith({
    bool? hasRefusedNewsLetter,
    bool? checkedConditions,
    bool? checkedPrivacyPolicy,
  }) {
    return AgreementsMissing(
      hasRefusedNewsLetter: hasRefusedNewsLetter ?? this.hasRefusedNewsLetter,
      checkedConditions: checkedConditions ?? this.checkedConditions,
      checkedPrivacyPolicy: checkedPrivacyPolicy ?? this.checkedPrivacyPolicy,
    );
  }
}
