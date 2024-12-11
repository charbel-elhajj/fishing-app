import 'package:click_and_fish/core/entities/address_prediction.dart';

class AddressSearchService {
  Future<List<AddressPrediction>> searchAddress(String query) async {
    await Future.delayed(const Duration(seconds: 1));

    return [
      AddressPrediction(placeId: '1', description: '71 rue saint Blaise, 75020 Paris, France'),
    ];
  }
}
