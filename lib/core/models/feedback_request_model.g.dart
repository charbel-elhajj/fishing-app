// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'feedback_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FeedbackRequestModel _$FeedbackRequestModelFromJson(Map json) => FeedbackRequestModel(
      content: json['content'] as String,
      tripId: json['tripId'] as String,
      feedbackScope: stringToFeedbackScope(json['feedbackScope'] as String),
    );

Map<String, dynamic> _$FeedbackRequestModelToJson(FeedbackRequestModel instance) => <String, dynamic>{
      'content': instance.content,
      'tripId': instance.tripId,
      'feedbackScope': feedbackScopeToString(instance.feedbackScope),
    };
