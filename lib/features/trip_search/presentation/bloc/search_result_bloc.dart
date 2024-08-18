import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:fish_mate/features/trip_search/domain/entities/trip.dart';
import 'package:fish_mate/features/trip_search/domain/entities/trip_search_request.dart';
import 'package:fish_mate/features/trip_search/domain/usecases/search_trip.dart';

part 'search_result_event.dart';
part 'search_result_state.dart';

class SearchResultBloc extends Bloc<SearchResultEvent, SearchResultState> {
  SearchResultBloc({required this.searchTrip}) : super(SearchResultLoading()) {
    on<PageLoaded>(_onPageLoaded);
  }

  final SearchTrip searchTrip;

  FutureOr<void> _onPageLoaded(PageLoaded event, Emitter<SearchResultState> emit) async {
    emit(SearchResultLoading());
    final result = await searchTrip(event.request);

    result.fold(
      (l) => null,
      (r) => emit(SearchResultSuccess(request: event.request, trips: r)),
    );
  }
}
