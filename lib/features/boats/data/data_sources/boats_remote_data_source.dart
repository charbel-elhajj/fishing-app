import 'package:click_and_fish/core/error/exceptions.dart';
import 'package:click_and_fish/core/models/boat_request_model.dart';
import 'package:click_and_fish/core/models/boat_type_model.dart';
import 'package:click_and_fish/core/services/http_client_service.dart';
import 'package:click_and_fish/core/utils/convert_to_multipart_file.dart';
import 'package:dio/dio.dart';

abstract class BoatsRemoteDataSource {
  Future<List<BoatTypeModel>> fetchBoatTypes();

  Future<void> submitBoat(BoatRequestModel request);
}

class BoatsRemoteDataSourceImpl implements BoatsRemoteDataSource {
  BoatsRemoteDataSourceImpl({required this.client});

  final HttpClientService client;

  @override
  Future<List<BoatTypeModel>> fetchBoatTypes() async {
    final response = await client.get(RequestOptions(path: '/boats/types'));

    if (response.data != null) {
      final jsonList = response.data as List;

      return jsonList.map((e) => BoatTypeModel.fromJson(e)).toList();
    } else {
      throw ServerException();
    }
  }

  @override
  Future<void> submitBoat(BoatRequestModel request) async {
    final data = request.toJson();
    final photos = await Future.wait(request.photos?.map((f) async => convertToMultipartFile(f)).toList() ?? []);
    data.update('photos', (_) => photos);

    await client.post(RequestOptions(
      path: '/boats/',
      data: FormData.fromMap(data),
    ));
  }
}
