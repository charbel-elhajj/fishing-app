import 'package:bloc/bloc.dart';
import 'package:click_and_fish/core/entities/user_details.dart';
import 'package:click_and_fish/core/services/authentication_service.dart';
import 'package:equatable/equatable.dart';
import 'package:click_and_fish/core/entities/user_request.dart';

part 'user_state.dart';

class UserCubit extends Cubit<UserState> {
  UserCubit({required this.authenticationService}) : super(UserInitial());

  final AuthenticationService authenticationService;

  void updateUserRequest(UserRequest? userRequest) {
    if (userRequest != null) {
      if (state is UserSigningUp) {
        emit(UserSigningUp(user: userRequest));
      }
    }
  }

  void startSignup() {
    emit(
      UserSigningUp(
        user: UserRequest(
          firstName: authenticationService.firstName,
          lastName: authenticationService.lastName,
        ),
      ),
    );
  }

  void goToInitialState() {
    emit(UserInitial());
  }

  void signin(UserDetails userDetails) {
    emit(UserLoggedIn(userDetails: userDetails));
  }

  void refresh(UserDetails userDetails) {
    emit(UserLoggedIn(userDetails: userDetails));
  }
}
