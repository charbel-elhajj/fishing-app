import 'package:click_and_fish/core/entities/boat_type.dart';
import 'package:click_and_fish/core/entities/measure.dart';

class Boat {
  final String id;
  final BoatType boatType;
  final String brandAndModel;
  final int constructionYear;
  final Measure length;
  final String motor;
  final int nbSeats;
  final List<String>? photos;

  Boat({
    required this.id,
    required this.boatType,
    required this.brandAndModel,
    required this.constructionYear,
    required this.length,
    required this.motor,
    required this.nbSeats,
    required this.photos,
  });
}
