import 'package:click_and_fish/core/entities/boat_request.dart';
import 'package:click_and_fish/core/error/failures.dart';
import 'package:click_and_fish/core/usecases/usecase.dart';
import 'package:click_and_fish/features/boats/domain/entities/boat_form_request.dart';
import 'package:click_and_fish/features/boats/domain/repositories/boats_repository.dart';
import 'package:dartz/dartz.dart';

class SubmitBoat extends UseCase<Null, BoatFormRequest> {
  SubmitBoat({required this.repository});

  final BoatsRepository repository;

  @override
  Future<Either<Failure, Null>> call(BoatFormRequest params) async {
    if (params.hasMandatoryParameters) {
      final request = BoatRequest(
        typeId: params.typeId!,
        brandAndModel: params.brandAndModel!,
        constructionYear: params.constructionYear!,
        length: params.length!,
        motor: params.motor!,
        nbSeats: params.nbSeats!,
        photos: params.photos,
      );
      return repository.submitBoat(request);
    } else {
      return Left(MissingParamsFailure());
    }
  }
}
