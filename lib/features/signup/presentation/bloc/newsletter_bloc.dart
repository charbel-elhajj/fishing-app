import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:click_and_fish/core/cubits/user_cubit.dart';
import 'package:equatable/equatable.dart';

part 'newsletter_event.dart';
part 'newsletter_state.dart';

class NewsletterBloc extends Bloc<NewsletterEvent, NewsletterState> {
  NewsletterBloc({
    required this.userCubit,
  }) : super(NewsletterSubmittingChoice()) {
    on<NewsletterToggled>(_onNewsletterToggled);
    on<FormSubmitted>(_onFormSubmitted);
  }

  final UserCubit userCubit;

  FutureOr<void> _onNewsletterToggled(NewsletterToggled event, Emitter<NewsletterState> emit) {
    emit(NewsletterSubmittingChoice(hasRefusedoNewsLetter: event.value));
  }

  FutureOr<void> _onFormSubmitted(FormSubmitted event, Emitter<NewsletterState> emit) {
    if (userCubit.state is UserSigningUp && state is NewsletterSubmittingChoice) {
      final user = (userCubit.state as UserSigningUp).user;

      userCubit.updateUserRequest(
        user.copyWith(hasSubscribedToNewsLetter: !(state as NewsletterSubmittingChoice).hasRefusedoNewsLetter),
      );
    }
  }
}
