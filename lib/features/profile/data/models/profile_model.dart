import 'package:fish_mate/core/utils/enums.dart';
import 'package:fish_mate/features/profile/data/models/boat_model.dart';
import 'package:fish_mate/features/profile/domain/entities/profile.dart';
import 'package:json_annotation/json_annotation.dart';

part 'profile_model.g.dart';

@JsonSerializable()
class ProfileModel implements Profile {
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
  final bool verifiedphone;
  final String description;
  final String imageUrl;
  final int totalPublishedTrips;
  final String email;
  final String phone;
  final DateTime birthDate;
  final List<BoatModel> boats;

  ProfileModel({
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
    required this.verifiedphone,
    required this.description,
    required this.imageUrl,
    required this.totalPublishedTrips,
    required this.email,
    required this.phone,
    required this.birthDate,
    required this.boats,
  });

  factory ProfileModel.fromJson(Map<String, dynamic> json) {
    return _$ProfileModelFromJson(json);
  }

  Map<String, dynamic> toJson() => _$ProfileModelToJson(this);

  @override
  String get fullName => '$firstName $lastName';
}
