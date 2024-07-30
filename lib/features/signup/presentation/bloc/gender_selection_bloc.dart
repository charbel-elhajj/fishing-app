import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:fish_mate/core/cubits/user_cubit.dart';
import 'package:fish_mate/core/entities/user_request.dart';

part 'gender_selection_event.dart';
part 'gender_selection_state.dart';

class GenderSelectionBloc extends Bloc<GenderSelectionEvent, GenderSelectionState> {
  GenderSelectionBloc({required this.userCubit}) : super(GenderSelectionInitial()) {
    on<GenderSelected>(_onGenderSelected);
  }

  final UserCubit userCubit;

  void _onGenderSelected(GenderSelected event, Emitter<GenderSelectionState> emit) {
    if (state is GenderSelectionInitial) {
      final user = (userCubit.state as UserSigningUp).user;

      userCubit.updateUserRequest(user.copyWith(gender: event.value));
      emit(GenderSelectionSuccess());
      emit(GenderSelectionInitial());
    }
  }
}
