part of 'optional_information_integration_bloc.dart';

class OptionalInformationIntegrationState extends Equatable {
  const OptionalInformationIntegrationState();

  @override
  List<Object> get props => [];
}

class OptionalInformationIntegrationInitial extends OptionalInformationIntegrationState {}

class TransitioningToProfilePicture extends OptionalInformationIntegrationState {}

class TransitioningToIdVerification extends OptionalInformationIntegrationState {}

class InfoComplete extends OptionalInformationIntegrationState {}
