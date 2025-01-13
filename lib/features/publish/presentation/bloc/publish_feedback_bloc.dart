import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:click_and_fish/core/entities/feedback_request.dart';
import 'package:click_and_fish/core/utils/enums.dart';
import 'package:click_and_fish/features/publish/domain/usecases/submit_feedback.dart';
import 'package:confetti/confetti.dart';
import 'package:equatable/equatable.dart';

part 'publish_feedback_event.dart';
part 'publish_feedback_state.dart';

class PublishFeedbackBloc extends Bloc<PublishFeedbackEvent, PublishFeedbackState> {
  PublishFeedbackBloc({
    required this.submitFeedback,
  }) : super(Loading()) {
    on<PageLoaded>(_onPageLoaded);
    on<FeedbackSubmitted>(_onFeedbackSubmitted);
  }

  final SubmitFeedback submitFeedback;

  FutureOr<void> _onPageLoaded(PageLoaded event, Emitter<PublishFeedbackState> emit) {
    final controller = ConfettiController(duration: const Duration(seconds: 2));
    emit(PublishFeedbackInitial(tripId: event.tripId, confettiController: controller));
    controller.play();
  }

  @override
  Future<void> close() {
    if (state is PublishFeedbackInitial) {
      (state as PublishFeedbackInitial).confettiController.dispose();
    }
    return super.close();
  }

  FutureOr<void> _onFeedbackSubmitted(FeedbackSubmitted event, Emitter<PublishFeedbackState> emit) async {
    if (event.feedback.isNotEmpty && state is PublishFeedbackInitial) {
      final currentState = state as PublishFeedbackInitial;
      emit(Loading());
      final request = FeedbackRequest(
        content: event.feedback,
        tripId: currentState.tripId,
        feedbackScope: FeedbackScope.tripCreation,
      );
      await submitFeedback(request);
      emit(SubmitSuccess());
    }
  }
}
