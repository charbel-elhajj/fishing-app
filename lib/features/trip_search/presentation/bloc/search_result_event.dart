part of 'search_result_bloc.dart';

class SearchResultEvent extends Equatable {
  const SearchResultEvent();

  @override
  List<Object> get props => [];
}

class PageLoaded extends SearchResultEvent {
  final TripSearchRequest request;

  PageLoaded(this.request);
}
