import 'package:click_and_fish/core/error/failures.dart';
import 'package:click_and_fish/core/services/location_service.dart';
import 'package:click_and_fish/core/usecases/usecase.dart';
import 'package:click_and_fish/core/utils/constants.dart';
import 'package:dartz/dartz.dart';

class DetectCountry extends UseCase<String, NoParams> {
  final LocationService locationService;

  DetectCountry({required this.locationService});

  @override
  Future<Either<Failure, String>> call(NoParams params) async {
    final result = await locationService.retrieveCountry();

    if (result.isRight()) {
      final country = (result as Right<Failure, String>).value;
      if (supportedCountries.contains(country)) {
        return Right(country);
      } else {
        return Left(CountryDetectionFailure());
      }
    } else {
      return result;
    }
  }
}
