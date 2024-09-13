import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:click_and_fish/core/cubits/user_cubit.dart';
import 'package:click_and_fish/core/utils/enums.dart';

part 'level_selection_event.dart';
part 'level_selection_state.dart';

class LevelSelectionBloc extends Bloc<LevelSelectionEvent, LevelSelectionState> {
  LevelSelectionBloc({required this.userCubit}) : super(LevelSelectionInitial()) {
    on<LevelSelected>(_onLevelSelected);
  }

  final UserCubit userCubit;

  void _onLevelSelected(LevelSelected event, Emitter<LevelSelectionState> emit) {
    if (state is LevelSelectionInitial) {
      final user = (userCubit.state as UserSigningUp).user;

      userCubit.updateUserRequest(user.copyWith(level: event.value));
      emit(LevelSelectionSuccess());
      emit(LevelSelectionInitial());
    }
  }
}
