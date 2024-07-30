import 'package:bloc/bloc.dart';
import 'package:fish_mate/core/cubits/user_cubit.dart';
import 'package:fish_mate/core/entities/user_request.dart';
import 'package:fish_mate/features/signup/presentation/bloc/birth_date_bloc.dart';
import 'package:fish_mate/features/signup/presentation/bloc/email_signup_bloc.dart';
import 'package:fish_mate/features/signup/presentation/bloc/gender_selection_bloc.dart';
import 'package:fish_mate/features/signup/presentation/bloc/level_selection_bloc.dart';
import 'package:fish_mate/features/signup/presentation/bloc/name_input_bloc.dart';
import 'package:fish_mate/features/signup/presentation/bloc/password_creation_bloc.dart';
import 'package:fish_mate/features/signup/presentation/bloc/phone_number_bloc.dart';
import 'package:fish_mate/features/signup/presentation/bloc/signup_method_selection_bloc.dart';
import 'package:fish_mate/injection_manager.dart';

class FishMateObserver extends BlocObserver {
  @override
  void onEvent(Bloc bloc, Object? event) {
    super.onEvent(bloc, event);
  }

  @override
  void onError(BlocBase bloc, Object error, StackTrace stackTrace) {
    super.onError(bloc, error, stackTrace);
  }

  @override
  void onChange(BlocBase bloc, Change change) {
    super.onChange(bloc, change);
  }

  @override
  void onTransition(Bloc bloc, Transition transition) {
    super.onTransition(bloc, transition);
  }

  @override
  void onClose(BlocBase bloc) {
    if (bloc is SignupMethodSelectionBloc) {
      _userCubit.exitSignup();
    } else if (bloc is EmailSignupBloc) {
      _userCubit.updateUserRequest(_currentUserRequest.deleteField(email: true, hasSubscribedToNewsLetter: true));
    } else if (bloc is PhoneNumberBloc) {
      _userCubit.updateUserRequest(_currentUserRequest.deleteField(dialCode: true, phone: true));
    } else if (bloc is PasswordCreationBloc) {
      _userCubit.updateUserRequest(_currentUserRequest.deleteField(password: true));
    } else if (bloc is NameInputBloc) {
      _userCubit.updateUserRequest(_currentUserRequest.deleteField(firstName: true, lastName: true));
    } else if (bloc is BirthDateBloc) {
      _userCubit.updateUserRequest(_currentUserRequest.deleteField(birthdate: true));
    } else if (bloc is GenderSelectionBloc) {
      _userCubit.updateUserRequest(_currentUserRequest.deleteField(gender: true));
    } else if (bloc is LevelSelectionBloc) {
      _userCubit.updateUserRequest(_currentUserRequest.deleteField(level: true));
    }

    super.onClose(bloc);
  }

  @override
  void onCreate(BlocBase bloc) {
    if (bloc is SignupMethodSelectionBloc) {
      _userCubit.startSignup();
    }
    super.onCreate(bloc);
  }

  UserCubit get _userCubit => getIt<UserCubit>();
  UserRequest get _currentUserRequest => (_userCubit.state as UserSigningUp).user;
}
