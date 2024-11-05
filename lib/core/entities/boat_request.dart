import 'dart:io';
import 'package:click_and_fish/core/entities/measure_request.dart';
import 'package:click_and_fish/core/models/boat_request_model.dart';

class BoatRequest implements BoatRequestModel {
  final String typeId;
  final String brandAndModel;
  final int constructionYear;
  final MeasureRequest length;
  final String motor;
  final int nbSeats;
  final List<File>? photos;

  BoatRequest({
    required this.typeId,
    required this.brandAndModel,
    required this.constructionYear,
    required this.length,
    required this.motor,
    required this.nbSeats,
    required this.photos,
  });

  @override
  Map<String, dynamic> toJson() => {};
}
