import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:click_and_fish/core/cubits/user_cubit.dart';
import 'package:equatable/equatable.dart';

part 'agreements_event.dart';
part 'agreements_state.dart';

class AgreementsBloc extends Bloc<AgreementsEvent, AgreementsState> {
  AgreementsBloc({
    required this.userCubit,
  }) : super(AgreementsSubmittingChoice()) {
    on<NewsletterToggled>(_onNewsletterToggled);
    on<FormSubmitted>(_onFormSubmitted);
    on<ConditionsAgreementToggled>(_onConditionsAgreementToggled);
    on<PrivacyPolicyToggled>(_onPrivacyPolicyToggled);
  }

  final UserCubit userCubit;

  FutureOr<void> _onFormSubmitted(FormSubmitted event, Emitter<AgreementsState> emit) {
    if (userCubit.state is UserSigningUp && state is AgreementsSubmittingChoice && _areAgreementsChecked(emit)) {
      final user = (userCubit.state as UserSigningUp).user;

      userCubit.updateUserRequest(
        user.copyWith(hasSubscribedToNewsLetter: (state as AgreementsSubmittingChoice).hasSubscribedToNewsLetter),
      );

      final currentState = state;
      emit(Transitionning());
      emit(currentState);
    }
  }

  bool _areAgreementsChecked(Emitter<AgreementsState> emit) {
    final currentState = state as AgreementsSubmittingChoice;
    final checkedConditions = currentState.checkedConditions;
    final checkedPrivacyPolicy = currentState.checkedPrivacyPolicy;
    final hasSubscribedToNewsLetter = currentState.hasSubscribedToNewsLetter;

    if (checkedConditions && checkedPrivacyPolicy) {
      return true;
    } else {
      emit(AgreementsMissing(
        hasSubscribedToNewsLetter: hasSubscribedToNewsLetter,
        checkedConditions: checkedConditions,
        checkedPrivacyPolicy: checkedPrivacyPolicy,
      ));
      return false;
    }
  }

  FutureOr<void> _onConditionsAgreementToggled(
    ConditionsAgreementToggled event,
    Emitter<AgreementsState> emit,
  ) {
    final currentState = state as AgreementsSubmittingChoice;
    emit(currentState.copyWith(checkedConditions: event.value));
  }

  FutureOr<void> _onPrivacyPolicyToggled(
    PrivacyPolicyToggled event,
    Emitter<AgreementsState> emit,
  ) {
    final currentState = state as AgreementsSubmittingChoice;
    emit(currentState.copyWith(checkedPrivacyPolicy: event.value));
  }

  FutureOr<void> _onNewsletterToggled(NewsletterToggled event, Emitter<AgreementsState> emit) {
    final currentState = state as AgreementsSubmittingChoice;
    emit(currentState.copyWith(hasSubscribedToNewsLetter: event.value));
  }
}
