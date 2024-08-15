import 'package:fish_mate/core/services/http_client_service.dart';
import 'package:fish_mate/features/trip_search/data/models/location_model.dart';

abstract class TripSearchRemoteDataSource {
  Future<List<LocationModel>> fetchPreviousSearch();

  Future<List<LocationModel>> searchLocation(String params);
}

class TripSearchRemoteDataSourceImpl implements TripSearchRemoteDataSource {
  TripSearchRemoteDataSourceImpl({required this.client});

  final HttpClientService client;

  @override
  Future<List<LocationModel>> fetchPreviousSearch() async {
    await Future.delayed(const Duration(seconds: 1));

    return List.generate(
      2,
      (index) => LocationModel(
        id: '$index',
        city: 'Marseille',
        description: 'Vieux-Port de Marseille $index, France',
      ),
    );
  }

  @override
  Future<List<LocationModel>> searchLocation(String params) async {
    await Future.delayed(const Duration(seconds: 1));

    return List.generate(
      5,
      (index) => LocationModel(
        id: '$index',
        city: 'Marseille',
        description: 'Vieux-Port de Marseille $index, France',
      ),
    );
  }
}
