part of 'location_search_bloc.dart';

class LocationSearchEvent extends Equatable {
  const LocationSearchEvent();

  @override
  List<Object> get props => [];
}

class LocationSearchStarted extends LocationSearchEvent {}

class LocationSearchQuerySubmitted extends LocationSearchEvent {
  LocationSearchQuerySubmitted(this.query);

  final String query;
}

class LocationSearchSelected extends LocationSearchEvent {
  LocationSearchSelected(this.location);

  final Location location;
}
