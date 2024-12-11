import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:click_and_fish/core/cubits/user_cubit.dart';
import 'package:click_and_fish/core/entities/boat.dart';
import 'package:click_and_fish/core/entities/trip_request.dart';
import 'package:click_and_fish/core/entities/user_details.dart';
import 'package:equatable/equatable.dart';

part 'boat_selection_event.dart';
part 'boat_selection_state.dart';

class BoatSelectionBloc extends Bloc<BoatSelectionEvent, BoatSelectionState> {
  BoatSelectionBloc({
    required this.userCubit,
  }) : super(Loading()) {
    on<PageLoaded>(_onPageLoaded);
    on<BoatSelected>(_onBoatSelected);
  }

  final UserCubit userCubit;

  FutureOr<void> _onPageLoaded(PageLoaded event, Emitter<BoatSelectionState> emit) {
    emit(ChoosingBoat(boats: _userDetails.boats ?? []));
  }

  FutureOr<void> _onBoatSelected(BoatSelected event, Emitter<BoatSelectionState> emit) {
    if (state is ChoosingBoat) {
      final currentState = state as ChoosingBoat;
      final boat = currentState.boats[event.index];
      emit(
        BoatSelectionSuccess(
          tripRequest: TripRequest(
            boatId: boat.id,
          ),
        ),
      );
      emit(currentState);
    }
  }

  UserDetails get _userDetails => (userCubit.state as UserLoggedIn).userDetails;
}
