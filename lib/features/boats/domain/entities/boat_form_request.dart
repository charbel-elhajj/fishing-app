import 'dart:io';

import 'package:click_and_fish/core/entities/measure_request.dart';

class BoatFormRequest {
  final String? typeId;
  final String? brandAndModel;
  final int? constructionYear;
  final MeasureRequest? length;
  final String? motor;
  final int? nbSeats;
  final List<File>? photos;

  BoatFormRequest({
    this.typeId,
    this.brandAndModel,
    this.constructionYear,
    this.length,
    this.motor,
    this.nbSeats,
    this.photos,
  });

  BoatFormRequest copyWith({
    String? typeId,
    String? brandAndModel,
    int? constructionYear,
    MeasureRequest? length,
    String? motor,
    int? nbSeats,
    List<File>? photos,
  }) =>
      BoatFormRequest(
        typeId: typeId ?? this.typeId,
        brandAndModel: brandAndModel ?? this.brandAndModel,
        constructionYear: constructionYear ?? this.constructionYear,
        length: length ?? this.length,
        motor: motor ?? this.motor,
        nbSeats: nbSeats ?? this.nbSeats,
        photos: photos ?? this.photos,
      );

  @override
  String toString() => [
        this.typeId,
        this.brandAndModel,
        this.constructionYear,
        this.length,
        this.motor,
        this.nbSeats,
        this.photos,
      ].toString();

  bool get hasMandatoryParameters => ![
        this.typeId,
        this.brandAndModel,
        this.constructionYear,
        this.length,
        this.motor,
        this.nbSeats,
      ].contains(null);
}
