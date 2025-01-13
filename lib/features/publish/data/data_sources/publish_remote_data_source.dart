import 'package:click_and_fish/core/error/exceptions.dart';
import 'package:click_and_fish/core/models/feedback_request_model.dart';
import 'package:click_and_fish/core/models/trip_request_model.dart';
import 'package:click_and_fish/core/models/trip_type_model.dart';
import 'package:click_and_fish/core/models/user_details_model.dart';
import 'package:click_and_fish/core/services/http_client_service.dart';
import 'package:dio/dio.dart';

abstract class PublishRemoteDataSource {
  Future<List<TripTypeModel>> fetchFishingTypes();

  Future<String> submitTripForm(TripRequestModel request);

  Future<void> submitFeedback(FeedbackRequestModel feedback);

  Future<UserDetailsModel> retrieveUserDetails();
}

class PublishRemoteDataSourceImpl implements PublishRemoteDataSource {
  final HttpClientService client;

  PublishRemoteDataSourceImpl({required this.client});

  @override
  Future<List<TripTypeModel>> fetchFishingTypes() async {
    final response = await client.get(RequestOptions(path: '/trips/types'));

    if (response.data != null) {
      final jsonList = response.data as List;

      return jsonList.map((e) => TripTypeModel.fromJson(e as Map<String, dynamic>)).toList();
    } else {
      throw ServerException();
    }
  }

  @override
  Future<String> submitTripForm(TripRequestModel request) async {
    final data = request.toJson();

    final response = await client.post(RequestOptions(
      path: '/trips/',
      data: data,
    ));

    // TODO: use full trip object when complete

    if (response.data != null) {
      final json = response.data as Map<String, dynamic>;

      return json['id'] as String;
    } else {
      throw ServerException();
    }
  }

  @override
  Future<UserDetailsModel> retrieveUserDetails() async {
    final response = await client.get(RequestOptions(path: '/users/details'));

    if (response.data != null) {
      final json = response.data as Map<String, dynamic>;
      return UserDetailsModel.fromJson(json);
    } else {
      throw ServerException();
    }
  }

  @override
  Future<void> submitFeedback(FeedbackRequestModel feedback) async {
    final data = feedback.toJson();

    await client.post(RequestOptions(
      path: '/feedback/',
      data: data,
    ));
  }
}
