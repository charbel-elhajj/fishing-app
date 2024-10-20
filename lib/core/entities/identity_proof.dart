import 'dart:io';

import 'package:click_and_fish/core/utils/enums.dart';

class IdentityProof {
  final String fullName;
  final File? file;
  final IdProofTypes idProofType;

  IdentityProof({
    required this.fullName,
    required this.idProofType,
    this.file,
  });
}
