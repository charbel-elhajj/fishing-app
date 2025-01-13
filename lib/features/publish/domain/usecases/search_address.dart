import 'package:click_and_fish/core/entities/address_prediction.dart';
import 'package:click_and_fish/core/services/address_search_service.dart';
import 'package:dartz/dartz.dart';
import 'package:click_and_fish/core/error/failures.dart';
import 'package:click_and_fish/core/usecases/usecase.dart';

class SearchAddress extends UseCase<List<AddressPrediction>, String> {
  SearchAddress({required this.addressSearchService});

  final AddressSearchService addressSearchService;

  @override
  Future<Either<Failure, List<AddressPrediction>>> call(String params) async {
    try {
      final result = await addressSearchService.searchAddress(params);

      return Right(result);
    } on Exception catch (_) {
      return Left(AddressSearchFailure());
    }
  }
}
