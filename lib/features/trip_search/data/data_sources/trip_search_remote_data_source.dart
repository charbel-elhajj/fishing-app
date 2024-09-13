import 'package:click_and_fish/core/models/fisher_model.dart';
import 'package:click_and_fish/core/models/money_model.dart';
import 'package:click_and_fish/core/models/trip_model.dart';
import 'package:click_and_fish/core/services/http_client_service.dart';
import 'package:click_and_fish/core/utils/enums.dart';
import 'package:click_and_fish/features/trip_search/data/models/location_model.dart';
import 'package:click_and_fish/features/trip_search/domain/entities/location.dart';

abstract class TripSearchRemoteDataSource {
  Future<List<LocationModel>> fetchPreviousSearch();

  Future<List<LocationModel>> searchLocation(String params);

  Future<List<TripModel>> searchTrip(Location? location, DateTime? date, int? people, int? children);
}

class TripSearchRemoteDataSourceImpl implements TripSearchRemoteDataSource {
  TripSearchRemoteDataSourceImpl({required this.client});

  final HttpClientService client;

  @override
  Future<List<LocationModel>> fetchPreviousSearch() async {
    await Future.delayed(const Duration(seconds: 1));

    return List.generate(
      2,
      (index) => LocationModel(
        id: '$index',
        city: 'Marseille',
        description: 'Vieux-Port de Marseille $index, France',
      ),
    );
  }

  @override
  Future<List<LocationModel>> searchLocation(String params) async {
    await Future.delayed(const Duration(seconds: 1));

    return List.generate(
      5,
      (index) => LocationModel(
        id: '$index',
        city: 'Marseille',
        description: 'Vieux-Port de Marseille $index, France',
      ),
    );
  }

  @override
  Future<List<TripModel>> searchTrip(Location? location, DateTime? date, int? people, int? children) async {
    await Future.delayed(const Duration(seconds: 1));
    final mockFisher = FisherModel(
      firstName: 'Lorem',
      lastName: 'IPSUM',
      level: Levels.advanced,
      rating: 2.4568,
      isVerified: true,
      completedTrips: 10,
      canceledTrips: 1,
      memberSince: DateTime(2024),
      verifiedId: true,
      verifiedEmail: true,
      verifiedPhone: false,
      description:
          'Lorem ipsum dolor sit amet, consectetur adipiscing elit.\n Sed non risus. Suspendisse lectus tortor, dignissim sit amet, adipiscing nec, ultricies sed, dolor.',
      totalPublishedTrips: 11,
      imageUrl: 'https://t3.ftcdn.net/jpg/02/99/04/20/360_F_299042079_vGBD7wIlSeNl7vOevWHiL93G4koMM967.jpg',
    );

    return List.generate(
      5,
      (index) => TripModel(
        id: '$index',
        addEquipmentPrice: index % 2 == 0 ? null : MoneyModel(amount: 100, currency: '€'),
        areChildrenAccepted: index % 2 == 0,
        boatDetails:
            'Lorem ipsum dolor sit amet, consectetur adipiscing elit.\n Sed non risus. Suspendisse lectus tortor, dignissim sit amet, adipiscing nec, ultricies sed, dolor. Cras elementum ultrices diam. Maecenas ligula massa, varius a, semper congue, euismod non, mi. Proin porttitor, orci nec nonummy molestie, enim est eleifend mi, non fermentum diam nisl sit amet erat. Duis semper. Duis arcu massa, scelerisque vitae, consequat in, pretium a, enim. Pellentesque congue. Ut in risus volutpat libero pharetra tempor. Cras vestibulum bibendum augue.',
        endTime: DateTime.now().add(const Duration(hours: 2, minutes: 45)),
        startTime: DateTime.now(),
        imageUrls: [],
        participants: List.generate(index, (_) => mockFisher),
        pricePerPerson: MoneyModel(amount: 100 * (index + 1), currency: '€'),
        publisher: mockFisher,
        totalPlaces: index + 1,
        location: LocationModel(
          id: '$index',
          city: 'Marseille',
          description: 'Vieux-Port de Marseille $index, France',
        ),
      ),
    );
  }
}
