import 'package:click_and_fish/core/models/trip_request_model.dart';
import 'package:click_and_fish/core/models/trip_type_model.dart';
import 'package:click_and_fish/core/services/http_client_service.dart';

abstract class PublishRemoteDataSource {
  Future<List<TripTypeModel>> fetchFishingTypes();

  Future<void> submitTripForm(TripRequestModel request);

  Future<void> submitFeedback(String feedback);
}

class PublishRemoteDataSourceImpl implements PublishRemoteDataSource {
  final HttpClientService client;

  PublishRemoteDataSourceImpl({required this.client});

  @override
  Future<List<TripTypeModel>> fetchFishingTypes() async {
    await Future.delayed(const Duration(seconds: 1));

    return [
      TripTypeModel(id: '1', displayName: 'Pêche au leurre, traine'),
      TripTypeModel(id: '2', displayName: 'Pêche à la ligne'),
      TripTypeModel(id: '3', displayName: 'Pêche au thon'),
      TripTypeModel(id: '4', displayName: 'Pêche au calamar'),
      TripTypeModel(id: '5', displayName: 'Chasse sous marine'),
    ];
  }

  @override
  Future<void> submitTripForm(TripRequestModel request) async {
    await Future.delayed(const Duration(seconds: 1));
  }

  @override
  Future<void> submitFeedback(String feedback) async {
    await Future.delayed(const Duration(seconds: 1));
  }
}
