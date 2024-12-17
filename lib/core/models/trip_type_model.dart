import 'package:click_and_fish/core/entities/trip_type.dart';

import 'package:json_annotation/json_annotation.dart';

part 'trip_type_model.g.dart';

@JsonSerializable()
class TripTypeModel extends TripType {
  TripTypeModel({
    required super.id,
    required super.translationKey,
  });

  factory TripTypeModel.fromJson(Map<String, dynamic> json) {
    return _$TripTypeModelFromJson(json);
  }

  Map<String, dynamic> toJson() => _$TripTypeModelToJson(this);
}
