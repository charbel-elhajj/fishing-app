import 'package:fish_mate/core/models/trip_model.dart';
import 'package:fish_mate/core/services/http_client_service.dart';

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
