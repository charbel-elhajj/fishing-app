part of 'boat_creation_integration_bloc.dart';

class BoatCreationIntegrationEvent extends Equatable {
  const BoatCreationIntegrationEvent();

  @override
  List<Object> get props => [];
}

class PageLoaded extends BoatCreationIntegrationEvent {
  final BoatFormRequest request;

  PageLoaded(this.request);
}
