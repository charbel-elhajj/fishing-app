import 'package:click_and_fish/core/error/exceptions.dart';
import 'package:click_and_fish/core/models/trip_request_model.dart';
import 'package:click_and_fish/core/models/trip_type_model.dart';
import 'package:click_and_fish/core/services/http_client_service.dart';
import 'package:dio/dio.dart';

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
    final response = await client.get(RequestOptions(path: '/trips/types'));

    if (response.data != null) {
      final jsonList = response.data as List;

      return jsonList.map((e) => e as TripTypeModel).toList();
    } else {
      throw ServerException();
    }
  }

  @override
  Future<void> submitTripForm(TripRequestModel request) async {
    final data = request.toJson();

    await client.post(RequestOptions(
      path: '/trips/',
      data: data,
    ));
  }

  @override
  Future<void> submitFeedback(String feedback) async {
    await Future.delayed(const Duration(seconds: 1));
  }
}
