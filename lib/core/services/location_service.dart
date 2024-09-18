import 'package:dartz/dartz.dart';
import 'package:click_and_fish/core/error/failures.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';

class LocationService {
  Future<Either<Failure, String>> retrieveCountry() async {
    final hasPermission = await _askForPermission();

    if (hasPermission) {
      final location = await Geolocator.getCurrentPosition();
      try {
        List<Placemark> placemarks = await placemarkFromCoordinates(location.latitude, location.longitude);

        if (placemarks.first.isoCountryCode == null) {
          throw Exception();
        }
        return Right(placemarks.first.isoCountryCode!);
      } catch (_) {
        return Left(CountryDetectionFailure());
      }
    } else {
      return Left(LocationPermissionFailure());
    }
  }

  Future<bool> _askForPermission() async {
    LocationPermission permission;

    final serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return false;
    }

    permission = await Geolocator.checkPermission();

    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    return !(deniedPermission.contains(permission));
  }

  List<LocationPermission> get deniedPermission => [
        LocationPermission.denied,
        LocationPermission.deniedForever,
        LocationPermission.unableToDetermine,
      ];
}
