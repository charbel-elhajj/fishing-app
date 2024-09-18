import 'package:click_and_fish/core/entities/fisher.dart';
import 'package:click_and_fish/core/utils/enums.dart';
import 'package:json_annotation/json_annotation.dart';

part 'fisher_model.g.dart';

@JsonSerializable()
class FisherModel extends Fisher {
  FisherModel({
    required super.firstName,
    required super.lastName,
    required super.level,
    required super.rating,
    required super.isVerified,
    required super.completedTrips,
    required super.canceledTrips,
    required super.memberSince,
    required super.verifiedId,
    required super.verifiedEmail,
    required super.verifiedPhone,
    required super.description,
    required super.imageUrl,
    required super.totalPublishedTrips,
  });

  factory FisherModel.fromJson(Map<String, dynamic> json) {
    return _$FisherModelFromJson(json);
  }

  Map<String, dynamic> toJson() => _$FisherModelToJson(this);
}
