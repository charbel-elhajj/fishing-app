part of 'search_bloc.dart';

class SearchState extends Equatable {
  const SearchState();

  @override
  List<Object> get props => [];
}

class SearchFillingForm extends SearchState {
  final int? people;
  final int? children;
  final DateTime? date;
  final Location? location;

  SearchFillingForm({
    this.people,
    this.children,
    this.date,
    this.location,
  });

  SearchFillingForm copyWith({
    int? people,
    int? children,
    DateTime? date,
    Location? location,
  }) {
    return SearchFillingForm(
      people: people ?? this.people,
      children: children ?? this.children,
      date: date ?? this.date,
      location: location ?? this.location,
    );
  }

  TripSearchRequest get request => TripSearchRequest(
        people: people,
        children: children,
        date: date,
        location: location,
      );

  @override
  List<Object> get props => [people ?? -1, children ?? -1, date ?? -1, location ?? -1];
}

class SearchSubmitSuccess extends SearchFillingForm {
  SearchSubmitSuccess({
    super.people,
    super.children,
    super.date,
    super.location,
  });
}
