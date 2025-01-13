import 'package:click_and_fish/core/entities/address_prediction.dart';
import 'package:click_and_fish/core/models/address_prediction_model.dart';
import 'package:click_and_fish/core/services/http_client_service.dart';
import 'package:dio/dio.dart';

class AddressSearchService {
  AddressSearchService({required this.client});

  final HttpClientService client;

  Future<List<AddressPrediction>> searchAddress(String query) async {
    try {
      final response = await client.get(RequestOptions(path: '/places/autocomplete'), {'query': query});

      if (response.data != null) {
        final jsonList = response.data as List;

        return jsonList.map((e) => AddressPredictionModel.fromJson(e as Map<String, dynamic>)).toList();
      } else {
        return [];
      }
    } on Exception catch (_) {
      return [];
    }
  }
}
