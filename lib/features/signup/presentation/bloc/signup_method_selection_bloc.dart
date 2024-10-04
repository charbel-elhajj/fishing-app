import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:click_and_fish/core/cubits/user_cubit.dart';
import 'package:click_and_fish/features/signup/domain/usecases/retrieve_access_token.dart';
import 'package:equatable/equatable.dart';
import 'package:click_and_fish/core/cubits/deep_link_cubit.dart';
import 'package:click_and_fish/core/services/authentication_service.dart';
import 'package:click_and_fish/core/usecases/usecase.dart';
import 'package:click_and_fish/features/signup/domain/usecases/retrieve_token.dart';

part 'signup_method_selection_event.dart';
part 'signup_method_selection_state.dart';

class SignupMethodSelectionBloc extends Bloc<SignupMethodSelectionEvent, SignupMethodSelectionState> {
  SignupMethodSelectionBloc({
    required this.authenticationService,
    required this.deepLinkCubit,
    required this.retrieveToken,
    required this.retrieveAccessToken,
    required this.userCubit,
  }) : super(
          SignupMethodSelectionSubmittingChoice(
            checkedConditions: false,
            checkedPrivacyPolicy: false,
          ),
        ) {
    on<EmailSignupButtonPressed>(_onEmailSignupButtonPressed);
    on<ConditionsAgreementToggled>(_onConditionsAgreementToggled);
    on<PrivacyPolicyToggled>(_onPrivacyPolicyToggled);
    on<TransitionStarted>(_onTransitionStarted);
    on<Authenticated>(_onAuthenticated);
    deepLinkCubit.stream.listen((event) {
      if (event is AuthDeepLinkReceived) {
        _authenticate(event.code);
      }
    });
  }

  final AuthenticationService authenticationService;
  final DeepLinkCubit deepLinkCubit;
  final RetrieveToken retrieveToken;
  final RetrieveAccessToken retrieveAccessToken;
  final UserCubit userCubit;

  FutureOr<void> _onEmailSignupButtonPressed(
    EmailSignupButtonPressed event,
    Emitter<SignupMethodSelectionState> emit,
  ) async {
    if (_areAgreementsChecked(emit)) {
      await retrieveToken(NoParams());
    }
  }

  FutureOr<void> _onConditionsAgreementToggled(
    ConditionsAgreementToggled event,
    Emitter<SignupMethodSelectionState> emit,
  ) {
    final currentState = state as SignupMethodSelectionSubmittingChoice;
    emit(currentState.copyWith(checkedConditions: event.value));
  }

  FutureOr<void> _onPrivacyPolicyToggled(
    PrivacyPolicyToggled event,
    Emitter<SignupMethodSelectionState> emit,
  ) {
    final currentState = state as SignupMethodSelectionSubmittingChoice;
    emit(currentState.copyWith(checkedPrivacyPolicy: event.value));
  }

  FutureOr<void> _onTransitionStarted(
    TransitionStarted event,
    Emitter<SignupMethodSelectionState> emit,
  ) {
    if (state is EmailSelectionValid) {
      emit(SignupMethodSelectionSubmittingChoice(
        checkedConditions: true,
        checkedPrivacyPolicy: true,
      ));
    }
  }

  void _authenticate(String code) async {
    final result = await retrieveAccessToken(code);

    result.fold(
      (l) => null,
      (r) => add(Authenticated()),
    );
  }

  FutureOr<void> _onAuthenticated(Authenticated event, Emitter<SignupMethodSelectionState> emit) {
    emit(
      EmailSelectionValid(
        checkedConditions: true,
        checkedPrivacyPolicy: true,
      ),
    );
  }

  bool _areAgreementsChecked(Emitter<SignupMethodSelectionState> emit) {
    final currentState = state as SignupMethodSelectionSubmittingChoice;
    final checkedConditions = currentState.checkedConditions;
    final checkedPrivacyPolicy = currentState.checkedPrivacyPolicy;
    if (checkedConditions && checkedPrivacyPolicy) {
      return true;
    } else {
      emit(SignupMethodSelectionError(
        checkedConditions: checkedConditions,
        checkedPrivacyPolicy: checkedPrivacyPolicy,
      ));
      return false;
    }
  }
}
