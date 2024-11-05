part of 'publish_mandatory_information_bloc.dart';

class PublishMandatoryInformationState extends Equatable {
  const PublishMandatoryInformationState();

  @override
  List<Object> get props => [];
}

class PublishMandatoryInformationInitial extends PublishMandatoryInformationState {}

class DisplayingMissingInformation extends PublishMandatoryInformationState {
  final bool emailVerified;
  final bool hasPhone;
  final bool hasBoat;

  DisplayingMissingInformation({
    required this.emailVerified,
    required this.hasPhone,
    required this.hasBoat,
  });

  @override
  List<Object> get props => [emailVerified, hasPhone, hasBoat];
}

class TransitionningToIntegrationView extends PublishMandatoryInformationState {}
