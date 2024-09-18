import 'dart:async';

import 'package:click_and_fish/core/usecases/usecase.dart';
import 'package:click_and_fish/features/splash/domain/usecases/check_valid_token.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'splash_event.dart';
part 'splash_state.dart';

class SplashBloc extends Bloc<SplashEvent, SplashState> {
  SplashBloc({
    required this.checkValidToken,
  }) : super(const SplashLoadInProgress()) {
    on<SplashStarted>(_onSplashStarted);
  }

  final CheckValidToken checkValidToken;

  FutureOr<void> _onSplashStarted(SplashStarted event, Emitter<SplashState> emit) async {
    await Future.delayed(const Duration(seconds: 1));
    final result = await checkValidToken(NoParams());

    result.fold(
      (l) => emit(const TokenRetrievalFailure()),
      (r) => emit(const TokenRetrievalSuccess()),
    );
  }
}
