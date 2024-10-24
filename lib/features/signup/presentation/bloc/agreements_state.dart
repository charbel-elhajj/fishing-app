part of 'agreements_bloc.dart';

class AgreementsState extends Equatable {
  const AgreementsState();

  @override
  List<Object> get props => [];
}

class Transitionning extends AgreementsState {}

class AgreementsSubmittingChoice extends AgreementsState {
  final bool hasSubscribedToNewsLetter;
  final bool checkedConditions;
  final bool checkedPrivacyPolicy;

  AgreementsSubmittingChoice({
    this.hasSubscribedToNewsLetter = false,
    this.checkedConditions = false,
    this.checkedPrivacyPolicy = false,
  });

  AgreementsSubmittingChoice copyWith({
    bool? hasSubscribedToNewsLetter,
    bool? checkedConditions,
    bool? checkedPrivacyPolicy,
  }) {
    return AgreementsSubmittingChoice(
      hasSubscribedToNewsLetter: hasSubscribedToNewsLetter ?? this.hasSubscribedToNewsLetter,
      checkedConditions: checkedConditions ?? this.checkedConditions,
      checkedPrivacyPolicy: checkedPrivacyPolicy ?? this.checkedPrivacyPolicy,
    );
  }

  @override
  List<Object> get props => [hasSubscribedToNewsLetter, checkedConditions, checkedPrivacyPolicy];
}

class AgreementsMissing extends AgreementsSubmittingChoice {
  AgreementsMissing({
    super.hasSubscribedToNewsLetter = false,
    super.checkedConditions = false,
    super.checkedPrivacyPolicy = false,
  });

  AgreementsMissing copyWith({
    bool? hasSubscribedToNewsLetter,
    bool? checkedConditions,
    bool? checkedPrivacyPolicy,
  }) {
    return AgreementsMissing(
      hasSubscribedToNewsLetter: hasSubscribedToNewsLetter ?? this.hasSubscribedToNewsLetter,
      checkedConditions: checkedConditions ?? this.checkedConditions,
      checkedPrivacyPolicy: checkedPrivacyPolicy ?? this.checkedPrivacyPolicy,
    );
  }
}
