part of 'publish_integration_bloc.dart';

class PublishIntegrationState extends Equatable {
  const PublishIntegrationState();

  @override
  List<Object> get props => [];
}

class PublishIntegrationInitial extends PublishIntegrationState {}

class TransitionningToMandatoryInformationForm extends PublishIntegrationState {}

class TransitionningToOptionalInformationForm extends PublishIntegrationState {}

class TransitionningToBankInformationForm extends PublishIntegrationState {}

class TransitionningToPublishInformation extends PublishIntegrationState {}
