part of 'fishing_type_selection_bloc.dart';

class FishingTypeSelectionState extends Equatable {
  const FishingTypeSelectionState();

  @override
  List<Object> get props => [];
}

class Loading extends FishingTypeSelectionState {}

class LoadError extends FishingTypeSelectionState {}

class FishingTypeSelectionInitial extends FishingTypeSelectionState {
  final List<TripType> types;
  final List<TripType> selectedTypes;
  final TripRequest request;

  FishingTypeSelectionInitial({
    required this.types,
    required this.request,
    required this.selectedTypes,
  });

  @override
  List<Object> get props => [types, selectedTypes, request];
}

class SelectionSuccess extends FishingTypeSelectionState {
  final TripRequest request;

  SelectionSuccess({required this.request});
}
