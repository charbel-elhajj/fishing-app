part of 'newsletter_bloc.dart';

class NewsletterState extends Equatable {
  const NewsletterState();

  @override
  List<Object> get props => [];
}

class NewsletterSubmittingChoice extends NewsletterState {
  final bool hasRefusedoNewsLetter;

  NewsletterSubmittingChoice({
    this.hasRefusedoNewsLetter = false,
  });

  NewsletterSubmittingChoice copyWith({
    bool? hasRefusedoNewsLetter,
  }) {
    return NewsletterSubmittingChoice(
      hasRefusedoNewsLetter: hasRefusedoNewsLetter ?? this.hasRefusedoNewsLetter,
    );
  }

  @override
  List<Object> get props => [hasRefusedoNewsLetter];
}
