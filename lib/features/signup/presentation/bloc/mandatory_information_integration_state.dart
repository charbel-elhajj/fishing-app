part of 'mandatory_information_integration_bloc.dart';

class MandatoryInformationIntegrationState extends Equatable {
  const MandatoryInformationIntegrationState();

  @override
  List<Object> get props => [];
}

class MandatoryInformationIntegrationInitial extends MandatoryInformationIntegrationState {}

class TransitionningToEmail extends MandatoryInformationIntegrationState {}

class TransitionningToPhone extends MandatoryInformationIntegrationState {}

class TransitionningToBoat extends MandatoryInformationIntegrationState {}

class InfoComplete extends MandatoryInformationIntegrationState {}
