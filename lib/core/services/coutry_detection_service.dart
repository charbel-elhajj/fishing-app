import 'package:ip_country_lookup/ip_country_lookup.dart';

class CoutryDetectionService {
  final ipCountryLookup = IpCountryLookup();

  Future<String?> retrieveCountryCode() async {
    try {
      final countryData = await ipCountryLookup.getIpLocationData();
      return countryData.country_code;
    } on Exception catch (_) {
      return null;
    }
  }
}
