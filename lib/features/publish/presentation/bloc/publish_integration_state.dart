part of 'publish_integration_bloc.dart';

class PublishIntegrationState extends Equatable {
  const PublishIntegrationState();

  @override
  List<Object> get props => [];
}

class PublishIntegrationInitial extends PublishIntegrationState {}

class TransitioningToMandatoryInformationForm extends PublishIntegrationState {}

class TransitioningToOptionalInformationForm extends PublishIntegrationState {}

class TransitioningToBankInformationForm extends PublishIntegrationState {}

class TransitioningToPublishInformation extends PublishIntegrationState {}
