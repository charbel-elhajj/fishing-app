import 'dart:io';

import 'package:click_and_fish/core/entities/measure.dart';

class BoatRequest {
  final String typeId;
  final String brandAndModel;
  final int constructionYear;
  final Measure length;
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
}
