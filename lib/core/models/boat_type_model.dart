import 'package:click_and_fish/core/entities/boat_type.dart';
import 'package:json_annotation/json_annotation.dart';

part 'boat_type_model.g.dart';

@JsonSerializable()
class BoatTypeModel extends BoatType {
  BoatTypeModel({
    required super.id,
    required super.translationKey,
  });

  factory BoatTypeModel.fromJson(Map<String, dynamic> json) {
    return _$BoatTypeModelFromJson(json);
  }

  Map<String, dynamic> toJson() => _$BoatTypeModelToJson(this);
}
