import 'dart:io';
import 'package:click_and_fish/core/entities/measure_request.dart';
import 'package:click_and_fish/core/models/boat_request_model.dart';

class BoatRequest implements BoatRequestModel {
  final String type;
  final String brandAndModel;
  final int constructionYear;
  final MeasureRequest length;
  final String motor;
  final int nbSeats;
  final List<File>? photos;

  BoatRequest({
    required this.type,
    required this.brandAndModel,
    required this.constructionYear,
    required this.length,
    required this.motor,
    required this.nbSeats,
    required this.photos,
  });

  @override
  Map<String, dynamic> toJson() => {
        'type': {'id': this.type},
        'brandAndModel': this.brandAndModel,
        'constructionYear': this.constructionYear,
        'length': this.length.toJson(),
        'motor': this.motor,
        'nbSeats': this.nbSeats,
        'photos': this.photos
      };
}
