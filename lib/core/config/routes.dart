import 'package:fish_mate/core/widgets/bottom_navigation_bar_container.dart';
import 'package:fish_mate/features/chat/presentation/views/chat_main_view.dart';
import 'package:fish_mate/features/connection/presentation/views/connection_view.dart';
import 'package:fish_mate/features/login/presentation/views/email_login_view.dart';
import 'package:fish_mate/features/country_selection/presentation/views/country_selection_view.dart';
import 'package:fish_mate/features/login/presentation/views/login_method_selection_view.dart';
import 'package:fish_mate/features/login/presentation/views/reset_password_confirmation_view.dart';
import 'package:fish_mate/features/login/presentation/views/reset_password_sent_view.dart';
import 'package:fish_mate/features/login/presentation/views/reset_password_validation_view.dart';
import 'package:fish_mate/features/login/presentation/views/reset_password_view.dart';
import 'package:fish_mate/features/profile/presentation/views/profile_details_view.dart';
import 'package:fish_mate/features/profile/presentation/views/profile_menu_view.dart';
import 'package:fish_mate/features/publish/presentation/views/publish_information_view.dart';
import 'package:fish_mate/features/signup/presentation/views/birth_date_view.dart';
import 'package:fish_mate/features/signup/presentation/views/email_confirmation_view.dart';
import 'package:fish_mate/features/signup/presentation/views/email_signup_view.dart';
import 'package:fish_mate/features/signup/presentation/views/gender_selection_view.dart';
import 'package:fish_mate/features/signup/presentation/views/level_selection_view.dart';
import 'package:fish_mate/features/signup/presentation/views/name_input_view.dart';
import 'package:fish_mate/features/signup/presentation/views/password_creation_view.dart';
import 'package:fish_mate/features/signup/presentation/views/phone_confirmation_view.dart';
import 'package:fish_mate/features/signup/presentation/views/phone_number_view.dart';
import 'package:fish_mate/features/signup/presentation/views/signup_method_selection_view.dart';
import 'package:fish_mate/features/signup/presentation/views/signup_submission_view.dart';
import 'package:fish_mate/features/signup/presentation/views/user_info_test_view.dart';
import 'package:fish_mate/features/spalsh/presentation/views/splash_view.dart';
import 'package:fish_mate/features/trip_search/presentation/views/loaction_search_view.dart';
import 'package:fish_mate/features/trip_search/presentation/views/search_result_view.dart';
import 'package:fish_mate/features/trip_search/presentation/views/search_view.dart';
import 'package:fish_mate/features/trips/presentation/views/user_trips_view.dart';

final routes = {
  SplashView.routeName: (context) => const SplashView(),
  CountrySelectionView.routeName: (context) => const CountrySelectionView(),
  ConnectionView.routeName: (context) => const ConnectionView(),
  BottomNavigationBarContainer.routeName: (context) => const BottomNavigationBarContainer(),
  LoginMethodSelectionView.routeName: (context) => const LoginMethodSelectionView(),
  EmailLoginView.routeName: (context) => EmailLoginView(),
  ResetPasswordView.routeName: (context) => ResetPasswordView(),
  ResetPasswordSentView.routeName: (context) => const ResetPasswordSentView(),
  ResetPasswordConfirmationView.routeName: (context) => ResetPasswordConfirmationView(),
  ResetPasswordValidationView.routeName: (context) => ResetPasswordValidationView(),
  SignupMethodSelectionView.routeName: (context) => SignupMethodSelectionView(),
  EmailSignupView.routeName: (context) => EmailSignupView(),
  PhoneNumberView.routeName: (context) => PhoneNumberView(),
  EmailConfirmationView.routeName: (context) => EmailConfirmationView(),
  PhoneConfirmationView.routeName: (context) => PhoneConfirmationView(),
  PasswordCreationView.routeName: (context) => PasswordCreationView(),
  NameInputView.routeName: (context) => NameInputView(),
  BirthDateView.routeName: (context) => BirthDateView(),
  GenderSelectionView.routeName: (context) => GenderSelectionView(),
  LevelSelectionView.routeName: (context) => LevelSelectionView(),
  SignupSubmissionView.routeName: (context) => SignupSubmissionView(),
  SearchView.routeName: (context) => SearchView(),
  LocationSearchView.routeName: (context) => LocationSearchView(),
  SearchResultView.routeName: (context) => SearchResultView(),
  UserTripsView.routeName: (context) => UserTripsView(),
  ProfileMenuView.routeName: (context) => ProfileMenuView(),
  ProfileDetailsView.routeName: (context) => ProfileDetailsView(),
  ChatMainView.routeName: (context) => ChatMainView(),
  PublishInformationView.routeName: (context) => PublishInformationView(),
  UserInfoTestView.routeName: (context) => UserInfoTestView(),
};
