import 'package:fish_mate/core/error/failures.dart';
import 'package:fish_mate/core/services/coutry_detection_service.dart';
import 'package:fish_mate/core/usecases/usecase.dart';
import 'package:fish_mate/core/utils/constants.dart';
import 'package:dartz/dartz.dart';

class DetectCountry extends UseCase<String, NoParams> {
  final CoutryDetectionService coutryDetectionService;

  DetectCountry({required this.coutryDetectionService});

  @override
  Future<Either<Failure, String>> call(NoParams params) async {
    final country = await coutryDetectionService.retrieveCountryCode();

    if (supportedCountries.contains(country)) {
      return Right(country!);
    }

    return Left(CountryDetectionFailure());
  }
}
