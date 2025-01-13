part of 'boat_type_selection_bloc.dart';

sealed class BoatTypeSelectionState extends Equatable {
  const BoatTypeSelectionState();

  @override
  List<Object> get props => [];
}

class BoatTypeSelectionChoosing extends BoatTypeSelectionState {
  final List<BoatType> types;

  BoatTypeSelectionChoosing({required this.types});
}

class Loading extends BoatTypeSelectionState {}

class BoatTypeLoadError extends BoatTypeSelectionState {}

class BoatTypeSelectionSuccess extends BoatTypeSelectionState {
  final BoatFormRequest request;

  BoatTypeSelectionSuccess({required this.request});
}
