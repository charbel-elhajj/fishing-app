import 'package:fish_mate/core/utils/enums.dart';
import 'package:fish_mate/features/profile/domain/entities/boat.dart';

class Profile {
  Profile({
    required this.firstName,
    required this.lastName,
    required this.level,
    required this.rating,
    required this.isVerified,
    required this.completedTrips,
    required this.canceledTrips,
    required this.memberSince,
    required this.verifiedId,
    required this.verifiedEmail,
    required this.verifiedPhone,
    required this.description,
    required this.imageUrl,
    required this.totalPublishedTrips,
    required this.email,
    required this.phone,
    required this.birthDate,
    required this.boats,
  });

  final String firstName;
  final String lastName;
  final Levels level;
  final double? rating;
  final bool isVerified;
  final int completedTrips;
  final int canceledTrips;
  final DateTime memberSince;
  final bool verifiedId;
  final bool verifiedEmail;
  final bool verifiedPhone;
  final String description;
  final String imageUrl;
  final int totalPublishedTrips;
  final String email;
  final String phone;
  final DateTime birthDate;
  final List<Boat> boats;

  String get fullName => '$firstName $lastName';
}
