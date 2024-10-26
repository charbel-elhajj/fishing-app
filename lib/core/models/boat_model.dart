import 'package:click_and_fish/core/entities/boat.dart';
import 'package:click_and_fish/core/models/boat_type_model.dart';
import 'package:click_and_fish/core/models/measure_model.dart';
import 'package:json_annotation/json_annotation.dart';

part 'boat_model.g.dart';

@JsonSerializable()
class BoatModel implements Boat {
  final String id;
  final BoatTypeModel boatType;
  final String brandAndModel;
  final int constructionYear;
  final MeasureModel length;
  final String motor;
  final int nbSeats;
  final List<String>? photos;

  BoatModel({
    required this.id,
    required this.boatType,
    required this.brandAndModel,
    required this.constructionYear,
    required this.length,
    required this.motor,
    required this.nbSeats,
    required this.photos,
  });

  factory BoatModel.fromJson(Map<String, dynamic> json) {
    return _$BoatModelFromJson(json);
  }

  Map<String, dynamic> toJson() => _$BoatModelToJson(this);
}
