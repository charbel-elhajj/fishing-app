part of 'gender_selection_bloc.dart';

class GenderSelectionEvent extends Equatable {
  const GenderSelectionEvent();

  @override
  List<Object> get props => [];
}

class GenderSelected extends GenderSelectionEvent {
  const GenderSelected(this.value);

  final Genders value;

  @override
  List<Object> get props => [value];
}
