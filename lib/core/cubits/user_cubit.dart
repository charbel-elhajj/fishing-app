import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:fish_mate/core/entities/user_request.dart';

part 'user_state.dart';

class UserCubit extends Cubit<UserState> {
  UserCubit() : super(UserInitial());

  void updateUserRequest(UserRequest userRequest) {
    if (state is UserSigningUp) {
      emit(UserSigningUp(user: userRequest));
      print((state as UserSigningUp).user.email);
      print((state as UserSigningUp).user.hasSubscribedToNewsLetter);
    }
  }

  void startSignup() {
    emit(UserSigningUp(user: UserRequest()));
  }

  void exitSignup() {
    emit(UserInitial());
  }
}
