part of 'boat_type_selection_bloc.dart';

class BoatTypeSelectionEvent extends Equatable {
  const BoatTypeSelectionEvent();

  @override
  List<Object> get props => [];
}

class PageLoaded extends BoatTypeSelectionEvent {}

class BoatTypeSelected extends BoatTypeSelectionEvent {
  final BoatType value;

  BoatTypeSelected(this.value);
}
