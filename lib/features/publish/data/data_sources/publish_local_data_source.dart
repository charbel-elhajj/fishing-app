import 'package:click_and_fish/core/services/local_storage_service.dart';

abstract class PublishLocalDataSource {
  Future<void> markOptionalInformation();

  Future<bool> checkOptionalInformation();
}

class PublishLocalDataSourceImpl implements PublishLocalDataSource {
  LocalStorageService service;

  PublishLocalDataSourceImpl({required this.service});

  static const _optionalInformationKey = 'optional_info';

  @override
  Future<void> markOptionalInformation() {
    return service.write(_optionalInformationKey, 'true');
  }

  @override
  Future<bool> checkOptionalInformation() async {
    final result = await service.read(_optionalInformationKey);

    return result == 'true';
  }
}
