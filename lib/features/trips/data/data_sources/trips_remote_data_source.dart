import 'package:click_and_fish/core/models/trip_model.dart';
import 'package:click_and_fish/core/services/http_client_service.dart';

abstract class TripsRemoteDataSource {
  Future<List<TripModel>> fetchTrips();
}

class TripsRemoteDataSourceImpl implements TripsRemoteDataSource {
  final HttpClientService client;

  TripsRemoteDataSourceImpl({required this.client});

  @override
  Future<List<TripModel>> fetchTrips() async {
    await Future.delayed(const Duration(seconds: 1));

    return [];
  }
}
