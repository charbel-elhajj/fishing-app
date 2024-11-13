part of 'boat_selection_bloc.dart';

class BoatSelectionEvent extends Equatable {
  const BoatSelectionEvent();

  @override
  List<Object> get props => [];
}

class PageLoaded extends BoatSelectionEvent {}

class BoatSelected extends BoatSelectionEvent {
  final int index;

  BoatSelected(this.index);
}
