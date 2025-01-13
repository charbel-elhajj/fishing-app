part of 'trip_level_selection_bloc.dart';

class TripLevelSelectionState extends Equatable {
  const TripLevelSelectionState();

  @override
  List<Object> get props => [];
}

class Loading extends TripLevelSelectionState {}

class TripLevelSelectionInitial extends TripLevelSelectionState {
  final List<Levels> selectedLevels;
  final TripRequest request;

  TripLevelSelectionInitial({
    required this.request,
    required this.selectedLevels,
  });

  @override
  List<Object> get props => [selectedLevels];
}

class LevelSelectionSuccess extends TripLevelSelectionState {
  final TripRequest request;

  LevelSelectionSuccess({required this.request});
}
