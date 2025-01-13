import 'package:click_and_fish/core/models/feedback_request_model.dart';

class FeedbackRequest extends FeedbackRequestModel {
  FeedbackRequest({
    required super.content,
    required super.tripId,
    required super.feedbackScope,
  });
}
