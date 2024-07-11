part of 'country_selection_bloc.dart';

class CountrySelectionState extends Equatable {
  const CountrySelectionState();

  @override
  List<Object> get props => [];
}

class CountrySelectionLoading extends CountrySelectionState {
  const CountrySelectionLoading();
}

class CountrySelectionLocationFetched extends CountrySelectionState {
  final String country;

  const CountrySelectionLocationFetched(this.country);

  @override
  List<Object> get props => [country];
}

class CountrySelectorDisplayed extends CountrySelectionState {
  const CountrySelectorDisplayed({this.selectedCountry});

  final String? selectedCountry;

  @override
  List<Object> get props => selectedCountry == null ? [] : [selectedCountry!];
}
