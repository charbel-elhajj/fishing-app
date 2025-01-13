import 'package:click_and_fish/core/entities/trip_request.dart';
import 'package:click_and_fish/features/publish/domain/repositories/publish_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:click_and_fish/core/error/failures.dart';
import 'package:click_and_fish/core/usecases/usecase.dart';

class SubmitTripForm extends UseCase<String, TripRequest> {
  SubmitTripForm({required this.repository});

  final PublishRepository repository;

  @override
  Future<Either<Failure, String>> call(TripRequest params) async {
    return repository.submitTripForm(params);
  }
}
