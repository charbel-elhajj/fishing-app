import 'package:click_and_fish/features/profile/domain/entities/identity_proof_request.dart';
import 'package:click_and_fish/features/profile/domain/repositories/profile_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:click_and_fish/core/error/failures.dart';
import 'package:click_and_fish/core/usecases/usecase.dart';

class SubmitIdentityProof extends UseCase<Null, IdentityProofRequest> {
  SubmitIdentityProof({required this.repository});

  final ProfileRepository repository;

  @override
  Future<Either<Failure, Null>> call(IdentityProofRequest params) {
    return repository.submitIdentityProof(params);
  }
}
