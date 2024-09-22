part of 'newsletter_bloc.dart';

class NewsletterEvent extends Equatable {
  const NewsletterEvent();

  @override
  List<Object> get props => [];
}

class NewsletterToggled extends NewsletterEvent {
  final bool value;

  NewsletterToggled({required this.value});
}

class FormSubmitted extends NewsletterEvent {}
