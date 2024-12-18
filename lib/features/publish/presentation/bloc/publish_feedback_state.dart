part of 'publish_feedback_bloc.dart';

class PublishFeedbackState extends Equatable {
  const PublishFeedbackState();

  @override
  List<Object> get props => [];
}

class PublishFeedbackInitial extends PublishFeedbackState {
  final String tripId;

  PublishFeedbackInitial({required this.tripId});
}

class ConfettiPlaying extends PublishFeedbackInitial {
  final ConfettiController confettiController;

  ConfettiPlaying({
    required super.tripId,
    required this.confettiController,
  });

  @override
  List<Object> get props => [confettiController];
}

class SubmitSuccess extends PublishFeedbackState {}

class Loading extends PublishFeedbackState {}
