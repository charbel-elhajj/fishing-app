import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:click_and_fish/core/entities/trip_request.dart';
import 'package:equatable/equatable.dart';

part 'trip_publish_form_verification_event.dart';
part 'trip_publish_form_verification_state.dart';

class TripPublishFormVerificationBloc extends Bloc<TripPublishFormVerificationEvent, TripPublishFormVerificationState> {
  TripPublishFormVerificationBloc() : super(Loading()) {
    on<PageLoaded>(_onPageLoaded);
  }

  FutureOr<void> _onPageLoaded(PageLoaded event, Emitter<TripPublishFormVerificationState> emit) {
    if (event.request.hasAllInfo) {
      emit(FormCompletionSuccess());
    } else {
      emit(FormCompletionFailure());
    }
  }
}
