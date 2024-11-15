part of 'publish_feedback_bloc.dart';

class PublishFeedbackState extends Equatable {
  const PublishFeedbackState();

  @override
  List<Object> get props => [];
}

class PublishFeedbackInitial extends PublishFeedbackState {}

class ConfettiPlaying extends PublishFeedbackInitial {
  final ConfettiController confettiController;
  ConfettiPlaying(this.confettiController);

  @override
  List<Object> get props => [confettiController];
}

class SubmitSuccess extends PublishFeedbackInitial {}

class Loading extends PublishFeedbackInitial {}
