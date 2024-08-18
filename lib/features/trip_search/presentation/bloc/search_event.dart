part of 'search_bloc.dart';

class SearchEvent extends Equatable {
  const SearchEvent();

  @override
  List<Object> get props => [];
}

class PeopleSelected extends SearchEvent {
  final int value;

  PeopleSelected(this.value);
}

class ChildrenSelected extends SearchEvent {
  final int value;

  ChildrenSelected(this.value);
}

class DateSelected extends SearchEvent {
  final DateTime value;

  DateSelected(this.value);
}

class LocationSelected extends SearchEvent {
  final Location value;

  LocationSelected(this.value);
}

class SearchSubmitted extends SearchEvent {}
