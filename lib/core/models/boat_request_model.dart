import 'dart:io';

import 'package:click_and_fish/core/entities/boat_request.dart';
import 'package:click_and_fish/core/models/measure_model.dart';
import 'package:json_annotation/json_annotation.dart';

part 'boat_request_model.g.dart';

@JsonSerializable()
class BoatRequestModel implements BoatRequest {
  final String typeId;
  final String brandAndModel;
  final int constructionYear;
  final MeasureModel length;
  final String motor;
  final int nbSeats;
  @JsonKey(includeFromJson: false, includeToJson: false, defaultValue: null)
  final List<File>? photos;

  BoatRequestModel({
    required this.typeId,
    required this.brandAndModel,
    required this.constructionYear,
    required this.length,
    required this.motor,
    required this.nbSeats,
    this.photos,
  });

  factory BoatRequestModel.fromJson(Map<String, dynamic> json) {
    return _$BoatRequestModelFromJson(json);
  }

  Map<String, dynamic> toJson() => _$BoatRequestModelToJson(this);
}
