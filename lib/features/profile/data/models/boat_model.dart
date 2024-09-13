import 'package:click_and_fish/features/profile/domain/entities/boat.dart';
import 'package:json_annotation/json_annotation.dart';

part 'boat_model.g.dart';

@JsonSerializable()
class BoatModel extends Boat {
  BoatModel({
    required super.images,
    required super.type,
    required super.name,
    required super.year,
    required super.length,
  });

  factory BoatModel.fromJson(Map<String, dynamic> json) {
    return _$BoatModelFromJson(json);
  }

  Map<String, dynamic> toJson() => _$BoatModelToJson(this);
}
