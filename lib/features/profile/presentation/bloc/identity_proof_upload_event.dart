part of 'identity_proof_upload_bloc.dart';

class IdentityProofUploadEvent extends Equatable {
  const IdentityProofUploadEvent();

  @override
  List<Object> get props => [];
}

class IdentityProofTypeSelected extends IdentityProofUploadEvent {
  final IdProofTypes idProofType;

  IdentityProofTypeSelected(this.idProofType);
}

class PageLoaded extends IdentityProofUploadEvent {
  final String fullName;

  PageLoaded(this.fullName);
}
