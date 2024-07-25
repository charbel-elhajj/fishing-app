part of 'email_signup_bloc.dart';

class EmailSignupEvent extends Equatable {
  const EmailSignupEvent();

  @override
  List<Object> get props => [];
}

class NewsletterToggled extends EmailSignupEvent {
  final bool value;

  NewsletterToggled({required this.value});
}

class EmailSignupSubmitted extends EmailSignupEvent {
  final GlobalKey<FormState> formKey;
  final String email;

  EmailSignupSubmitted(this.formKey, this.email);
}
