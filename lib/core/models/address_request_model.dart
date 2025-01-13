import 'package:json_annotation/json_annotation.dart';

part 'address_request_model.g.dart';

@JsonSerializable()
class AddressRequestModel {
  final String streetAddress;
  final String city;
  final String state;
  final String postalCode;
  final String country;
  final String latitude;
  final String longitude;

  AddressRequestModel({
    required this.streetAddress,
    required this.city,
    required this.state,
    required this.postalCode,
    required this.country,
    required this.latitude,
    required this.longitude,
  });

  factory AddressRequestModel.fromJson(Map<String, dynamic> json) {
    return _$AddressRequestModelFromJson(json);
  }

  Map<String, dynamic> toJson() => _$AddressRequestModelToJson(this);
}
