import 'package:bloc/bloc.dart';
import 'package:fish_mate/core/cubits/user_cubit.dart';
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
      print('test');
      getIt<UserCubit>().exitSignup();
    }
    super.onClose(bloc);
  }

  @override
  void onCreate(BlocBase bloc) {
    if (bloc is SignupMethodSelectionBloc) {
      getIt<UserCubit>().startSignup();
    }
    super.onCreate(bloc);
  }
}
