import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:click_and_fish/features/boats/domain/entities/boat_form_request.dart';
import 'package:click_and_fish/features/boats/domain/usecases/submit_boat.dart';
import 'package:equatable/equatable.dart';

part 'boat_creation_integration_event.dart';
part 'boat_creation_integration_state.dart';

class BoatCreationIntegrationBloc extends Bloc<BoatCreationIntegrationEvent, BoatCreationIntegrationState> {
  BoatCreationIntegrationBloc({
    required this.submitBoat,
  }) : super(Loading()) {
    on<PageLoaded>(_onPageLoaded);
  }

  final SubmitBoat submitBoat;

  FutureOr<void> _onPageLoaded(PageLoaded event, Emitter<BoatCreationIntegrationState> emit) async {
    final result = await submitBoat(event.request);

    result.fold(
      (l) => emit(ShowingError()),
      (r) => emit(Succeeded()),
    );
  }
}
