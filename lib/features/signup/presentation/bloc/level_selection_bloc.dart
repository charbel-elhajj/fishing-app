import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:fish_mate/core/cubits/user_cubit.dart';
import 'package:fish_mate/core/entities/user_request.dart';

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
      print((userCubit.state as UserSigningUp).user);
      emit(LevelSelectionInitial());
    }
  }
}
