part of 'mandatory_information_integration_bloc.dart';

class MandatoryInformationIntegrationState extends Equatable {
  const MandatoryInformationIntegrationState();

  @override
  List<Object> get props => [];
}

class MandatoryInformationIntegrationInitial extends MandatoryInformationIntegrationState {}

class TransitioningToEmail extends MandatoryInformationIntegrationState {}

class TransitioningToPhone extends MandatoryInformationIntegrationState {}

class TransitioningToBoat extends MandatoryInformationIntegrationState {}

class InfoComplete extends MandatoryInformationIntegrationState {}
