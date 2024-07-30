part of 'email_signup_bloc.dart';

class EmailSignupState extends Equatable {
  const EmailSignupState();

  @override
  List<Object> get props => [];
}

class EmailSignupFillingForm extends EmailSignupState {
  final bool newsletterChecked;

  EmailSignupFillingForm({required this.newsletterChecked});

  @override
  List<Object> get props => [newsletterChecked];

  EmailSignupFillingForm copyWith({bool? newsletterChecked}) {
    return EmailSignupFillingForm(newsletterChecked: newsletterChecked ?? this.newsletterChecked);
  }
}

class EmailSignupLoading extends EmailSignupState {}

class EmailSignupSuccess extends EmailSignupFillingForm {
  EmailSignupSuccess({required super.newsletterChecked});
}

class EmailSignupFailure extends EmailSignupFillingForm {
  final String? error;

  EmailSignupFailure({required super.newsletterChecked, this.error});

  @override
  EmailSignupFailure copyWith({bool? newsletterChecked}) {
    return EmailSignupFailure(
      newsletterChecked: newsletterChecked ?? this.newsletterChecked,
      error: this.error,
    );
  }

  @override
  List<Object> get props => [error ?? '', newsletterChecked];
}
