import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'splash_event.dart';
part 'splash_state.dart';

class SplashBloc extends Bloc<SplashEvent, SplashState> {
  SplashBloc() : super(const SplashLoadInProgress()) {
    on<SplashStarted>(_onSplashStarted);
  }

  FutureOr<void> _onSplashStarted(SplashStarted event, Emitter<SplashState> emit) async {
    await Future.delayed(const Duration(seconds: 3));
    emit(const SplashLoadInSuccess());
  }
}
