part of 'search_result_bloc.dart';

sealed class SearchResultState extends Equatable {
  const SearchResultState();

  @override
  List<Object> get props => [];
}

class SearchResultLoading extends SearchResultState {}

class SearchResultSuccess extends SearchResultState {
  final List<Trip> trips;
  final TripSearchRequest request;

  SearchResultSuccess({
    required this.trips,
    required this.request,
  });
  @override
  List<Object> get props => [trips];
}
