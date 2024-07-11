part of 'country_selection_bloc.dart';

class CountrySelectionEvent extends Equatable {
  const CountrySelectionEvent();

  @override
  List<Object> get props => [];
}

class CountrySelectionStarted extends CountrySelectionEvent {
  const CountrySelectionStarted();
}

class SelectCountry extends CountrySelectionEvent {
  final String country;

  const SelectCountry(this.country);

  @override
  List<Object> get props => [country];
}

class SubmitCountry extends CountrySelectionEvent {
  final String country;

  const SubmitCountry(this.country);

  @override
  List<Object> get props => [country];
}
