import 'package:click_and_fish/core/models/identity_proof_model.dart';

class IdentityProofRequest extends IdentityProofModel {
  IdentityProofRequest({
    required super.fullName,
    required super.idProofType,
    super.file,
  });
}
