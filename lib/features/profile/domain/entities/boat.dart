import 'package:fish_mate/core/utils/enums.dart';

class Boat {
  Boat({
    required this.images,
    required this.type,
    required this.name,
    required this.year,
    required this.length,
  });

  final List<String> images;
  final BoatTypes type;
  final String name;
  final int year;
  final double length;
}
