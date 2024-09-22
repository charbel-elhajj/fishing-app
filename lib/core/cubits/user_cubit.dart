import 'package:bloc/bloc.dart';
import 'package:click_and_fish/features/signup/domain/entities/user.dart';
import 'package:equatable/equatable.dart';
import 'package:click_and_fish/core/entities/user_request.dart';

part 'user_state.dart';

class UserCubit extends Cubit<UserState> {
  UserCubit() : super(UserInitial());

  void updateUserRequest(UserRequest userRequest) {
    if (state is UserSigningUp) {
      emit(UserSigningUp(user: userRequest));
    }
  }

  void startSignup() {
    emit(UserSigningUp(user: UserRequest()));
  }

  void goToInitialState() {
    emit(UserInitial());
  }

  void signin(User user) {
    emit(UserLoggedIn(user: user));
  }
}
