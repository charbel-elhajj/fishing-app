part of 'agreements_bloc.dart';

class AgreementsEvent extends Equatable {
  const AgreementsEvent();

  @override
  List<Object> get props => [];
}

class NewsletterToggled extends AgreementsEvent {
  final bool value;

  NewsletterToggled({required this.value});
}

class ConditionsAgreementToggled extends AgreementsEvent {
  final bool value;

  ConditionsAgreementToggled({required this.value});
}

class PrivacyPolicyToggled extends AgreementsEvent {
  final bool value;

  PrivacyPolicyToggled({required this.value});
}

class FormSubmitted extends AgreementsEvent {}
