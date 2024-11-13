import 'package:click_and_fish/core/entities/address.dart';

class AddressSearchService {
  Future<List<Address>> searchAddress(String query) async {
    await Future.delayed(const Duration(seconds: 1));

    return [
      Address(
        streetAddress: '71 rue saint Blaise',
        city: 'Paris',
        state: 'Ile de France',
        postalCode: '75020',
        country: 'FR',
        latitude: 'latitude',
        longitude: 'longitude',
      ),
    ];
  }
}
