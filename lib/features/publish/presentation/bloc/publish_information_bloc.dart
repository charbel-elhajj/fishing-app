import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:click_and_fish/core/entities/trip_request.dart';
import 'package:click_and_fish/features/publish/domain/usecases/submit_trip_form.dart';
import 'package:equatable/equatable.dart';

part 'publish_information_event.dart';
part 'publish_information_state.dart';

class PublishInformationBloc extends Bloc<PublishInformationEvent, PublishInformationState> {
  PublishInformationBloc({
    required this.submitTripForm,
  }) : super(PublishInformationInitial()) {
    on<TripReceived>(_onTripReceived);
    on<TripSubmitted>(_onTripSubmitted);
    on<ConditionsChecked>(_onConditionsChecked);
  }

  final SubmitTripForm submitTripForm;

  FutureOr<void> _onTripReceived(TripReceived event, Emitter<PublishInformationState> emit) {
    emit(TripSubmittable(request: event.request, conditionsAccepted: false));
  }

  FutureOr<void> _onTripSubmitted(TripSubmitted event, Emitter<PublishInformationState> emit) async {
    if (state is TripSubmittable) {
      final currentState = state as TripSubmittable;
      final request = currentState.request;
      final conditionsAccepted = currentState.conditionsAccepted;
      if (conditionsAccepted) {
        emit(Loading());

        final result = await submitTripForm(currentState.request);
        result.fold(
          (l) {
            emit(PublishFailure());
            emit(PublishInformationInitial());
          },
          (r) {
            emit(PublishSuccess(tripId: r));
            emit(PublishInformationInitial());
          },
        );
      } else {
        emit(TripSubmittable(
          request: request,
          conditionsAccepted: conditionsAccepted,
          hasError: true,
        ));
      }
    }
  }

  FutureOr<void> _onConditionsChecked(ConditionsChecked event, Emitter<PublishInformationState> emit) {
    if (state is TripSubmittable) {
      final currentState = state as TripSubmittable;
      emit(TripSubmittable(request: currentState.request, conditionsAccepted: event.value));
    }
  }
}
