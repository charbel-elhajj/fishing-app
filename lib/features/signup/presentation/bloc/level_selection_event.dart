part of 'level_selection_bloc.dart';

class LevelSelectionEvent extends Equatable {
  const LevelSelectionEvent();

  @override
  List<Object> get props => [];
}

class LevelSelected extends LevelSelectionEvent {
  const LevelSelected(this.value);

  final Levels value;

  @override
  List<Object> get props => [value];
}
