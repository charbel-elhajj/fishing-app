part of 'boat_selection_bloc.dart';

class BoatSelectionState extends Equatable {
  const BoatSelectionState();

  @override
  List<Object> get props => [];
}

class Loading extends BoatSelectionState {}

class ChoosingBoat extends BoatSelectionState {
  final List<Boat> boats;

  ChoosingBoat({required this.boats});

  @override
  List<Object> get props => this.boats.map((b) => b.id).toList();
}

class BoatSelectionSuccess extends BoatSelectionState {
  final TripRequest tripRequest;

  BoatSelectionSuccess({required this.tripRequest});
}
