part of 'location_search_bloc.dart';

class LocationSearchState extends Equatable {
  const LocationSearchState();

  @override
  List<Object> get props => [];
}

class LocationSearchLoading extends LocationSearchState {}

class LocationSearchInProgress extends LocationSearchState {
  LocationSearchInProgress({
    required this.locations,
    required this.previousLocations,
    this.hasError = false,
  });

  final List<Location> locations;
  final List<Location> previousLocations;
  final bool hasError;

  @override
  List<Object> get props => [locations, previousLocations];
}

class LocationSearchSuccess extends LocationSearchState {
  LocationSearchSuccess({required this.selectedLocation});

  final Location selectedLocation;
}
