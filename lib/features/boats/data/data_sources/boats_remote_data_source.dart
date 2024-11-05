import 'package:click_and_fish/core/models/boat_request_model.dart';
import 'package:click_and_fish/core/models/boat_type_model.dart';
import 'package:click_and_fish/core/services/http_client_service.dart';

abstract class BoatsRemoteDataSource {
  Future<List<BoatTypeModel>> fetchBoatTypes();

  Future<void> submitBoat(BoatRequestModel request);
}

class BoatsRemoteDataSourceImpl implements BoatsRemoteDataSource {
  BoatsRemoteDataSourceImpl({required this.client});

  final HttpClientService client;

  @override
  Future<List<BoatTypeModel>> fetchBoatTypes() async {
    await Future.delayed(Duration(seconds: 1));

    return [
      BoatTypeModel(id: '1', displayName: 'Semi rigide'),
      BoatTypeModel(id: '2', displayName: 'Coque open'),
      BoatTypeModel(id: '3', displayName: 'Coque cabine'),
      BoatTypeModel(id: '4', displayName: 'Barque'),
      BoatTypeModel(id: '5', displayName: 'Voilier'),
    ];
  }

  @override
  Future<void> submitBoat(BoatRequestModel request) async {
    // TODO: implement success
    await Future.delayed(const Duration(seconds: 2));
    throw Exception();
  }
}
