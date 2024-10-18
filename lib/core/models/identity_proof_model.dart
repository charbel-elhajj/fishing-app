import 'dart:io';

import 'package:click_and_fish/core/entities/identity_proof.dart';
import 'package:click_and_fish/core/utils/enums.dart';
import 'package:json_annotation/json_annotation.dart';

part 'identity_proof_model.g.dart';

@JsonSerializable()
class IdentityProofModel implements IdentityProof {
  final String fullName;
  final IdProofTypes idProofType;
  @JsonKey(includeFromJson: false, includeToJson: false)
  final File? file;

  IdentityProofModel({
    required this.fullName,
    required this.idProofType,
    this.file,
  });
}
