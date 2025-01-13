part of 'boat_creation_integration_bloc.dart';

class BoatCreationIntegrationState extends Equatable {
  const BoatCreationIntegrationState();

  @override
  List<Object> get props => [];
}

class Loading extends BoatCreationIntegrationState {}

class ShowingError extends BoatCreationIntegrationState {}

class Succeeded extends BoatCreationIntegrationState {}
