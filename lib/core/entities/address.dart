import 'package:click_and_fish/core/models/address_request_model.dart';

class Address extends AddressRequestModel {
  Address({
    required super.streetAddress,
    required super.city,
    required super.state,
    required super.postalCode,
    required super.country,
    required super.latitude,
    required super.longitude,
  });
}
