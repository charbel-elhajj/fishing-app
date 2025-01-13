import 'dart:io';

import 'package:click_and_fish/core/models/measure_model.dart';
import 'package:json_annotation/json_annotation.dart';

part 'boat_request_model.g.dart';

@JsonSerializable()
class BoatRequestModel {
  @JsonKey(fromJson: _typeFromJson, toJson: _typeToJson)
  final String type;
  final String brandAndModel;
  final int constructionYear;
  final MeasureModel length;
  final String motor;
  final int nbSeats;
  @JsonKey(includeFromJson: false, includeToJson: false, defaultValue: null)
  final List<File>? photos;

  BoatRequestModel({
    required this.type,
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

  static String _typeFromJson(Map<String, String> json) => json['id']!;

  static Map<String, String> _typeToJson(String type) => {'id': type};

  Map<String, dynamic> toJson() => _$BoatRequestModelToJson(this);
}
