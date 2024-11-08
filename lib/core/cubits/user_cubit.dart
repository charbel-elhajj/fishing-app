import 'package:bloc/bloc.dart';
import 'package:click_and_fish/core/entities/boat.dart';
import 'package:click_and_fish/core/entities/boat_type.dart';
import 'package:click_and_fish/core/entities/measure.dart';
import 'package:click_and_fish/core/entities/user_details.dart';
import 'package:click_and_fish/core/services/authentication_service.dart';
import 'package:click_and_fish/core/utils/enums.dart';
import 'package:equatable/equatable.dart';
import 'package:click_and_fish/core/entities/user_request.dart';

part 'user_state.dart';

//TODO: rollback mock
class UserCubit extends Cubit<UserState> {
  UserCubit({required this.authenticationService})
      : super(UserLoggedIn(
            userDetails: UserDetails(
          firstName: 'firstName',
          lastName: 'lastName',
          birthDate: 972327869000,
          phone: 'null',
          dialCode: 'null',
          level: Levels.beginner,
          country: 'FR',
          language: 'fr',
          boats: [
            Boat(
              id: 'id',
              boatType: BoatType(id: 'id', displayName: 'displayName'),
              brandAndModel: 'brandAndModel',
              constructionYear: 0,
              length: Measure(value: 1, unit: 'm'),
              motor: 'motor',
              nbSeats: 2,
              photos: [],
            ),
          ],
          profilePhoto: 'https://t3.ftcdn.net/jpg/02/99/04/20/360_F_299042079_vGBD7wIlSeNl7vOevWHiL93G4koMM967.jpg',
          hasVerifiedIdentity: false,
          bankInformation: null,
        )));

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
}
