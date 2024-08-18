import 'package:fish_mate/core/utils/enums.dart';

class Fisher {
  Fisher({
    required this.firstName,
    required this.LastName,
    required this.level,
    required this.rating,
    required this.isVerified,
    required this.completedTrips,
    required this.canceledTrips,
    required this.memberSince,
    required this.verifiedId,
    required this.verifiedEmail,
    required this.verifiedphone,
    required this.description,
    required this.imageUrl,
    required this.totalPublishedTrips,
  });

  final String firstName;
  final String LastName;
  final Levels level;
  final double? rating;
  final bool isVerified;
  final int completedTrips;
  final int canceledTrips;
  final DateTime memberSince;
  final bool verifiedId;
  final bool verifiedEmail;
  final bool verifiedphone;
  final String description;
  final String imageUrl;
  final int totalPublishedTrips;

  String get fullName => '$firstName $LastName';
}
