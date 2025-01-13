part of 'publish_feedback_bloc.dart';

class PublishFeedbackState extends Equatable {
  const PublishFeedbackState();

  @override
  List<Object> get props => [];
}

class PublishFeedbackInitial extends PublishFeedbackState {
  final String tripId;
  final ConfettiController confettiController;

  PublishFeedbackInitial({
    required this.tripId,
    required this.confettiController,
  });
}

class SubmitSuccess extends PublishFeedbackState {}

class Loading extends PublishFeedbackState {}
