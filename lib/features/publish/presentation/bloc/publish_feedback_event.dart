part of 'publish_feedback_bloc.dart';

class PublishFeedbackEvent extends Equatable {
  const PublishFeedbackEvent();

  @override
  List<Object> get props => [];
}

class PageLoaded extends PublishFeedbackEvent {}

class FeedbackSubmitted extends PublishFeedbackEvent {
  final String feedback;

  FeedbackSubmitted(this.feedback);
}
