part of 'trip_level_selection_bloc.dart';

class TripLevelSelectionEvent extends Equatable {
  const TripLevelSelectionEvent();

  @override
  List<Object> get props => [];
}

class PageLoaded extends TripLevelSelectionEvent {
  final TripRequest request;

  PageLoaded(this.request);
}

class LevelValueChanged extends TripLevelSelectionEvent {
  final Levels level;
  final bool value;

  LevelValueChanged(this.level, this.value);
}

class SubmitChoice extends TripLevelSelectionEvent {}
