import 'package:click_and_fish/core/utils/enums.dart';
import 'package:json_annotation/json_annotation.dart';

part 'feedback_request_model.g.dart';

@JsonSerializable()
class FeedbackRequestModel {
  FeedbackRequestModel({
    required this.content,
    required this.tripId,
    required this.feedbackScope,
  });

  final String content;
  final String tripId;
  @JsonKey(toJson: feedbackScopeToString, fromJson: stringToFeedbackScope)
  final FeedbackScope feedbackScope;

  factory FeedbackRequestModel.fromJson(Map<String, dynamic> json) {
    return _$FeedbackRequestModelFromJson(json);
  }

  Map<String, dynamic> toJson() => _$FeedbackRequestModelToJson(this);
}
