import 'package:bloc/bloc.dart';
import 'package:click_and_fish/core/cubits/user_cubit.dart';
import 'package:click_and_fish/core/services/authentication_service.dart';
import 'package:equatable/equatable.dart';

part 'redirection_state.dart';

class RedirectionCubit extends Cubit<RedirectionState> {
  RedirectionCubit({
    required this.authenticationService,
    required this.userCubit,
  }) : super(RedirectionInitial());

  final AuthenticationService authenticationService;
  final UserCubit userCubit;

  void restartApp() {
    authenticationService.resetToken();
    emit(RestartingApp());
    emit(RedirectionInitial());
  }

  void navigateTo(String route, {dynamic arguments, void Function(Object? result)? onPop}) {
    emit(NavigatingToView(route: route, arguments: arguments, onPop: onPop));
    emit(RedirectionInitial());
  }
}
