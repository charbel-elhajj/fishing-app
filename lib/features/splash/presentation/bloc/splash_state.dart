part of 'splash_bloc.dart';

class SplashState extends Equatable {
  const SplashState();

  @override
  List<Object> get props => [];
}

class SplashLoadInProgress extends SplashState {
  const SplashLoadInProgress();
}

class TokenRetrievalSuccess extends SplashState {
  const TokenRetrievalSuccess();
}

class TokenRetrievalFailure extends SplashState {
  const TokenRetrievalFailure();
}
