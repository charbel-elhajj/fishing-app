part of 'identity_proof_upload_bloc.dart';

class IdentityProofUploadState extends Equatable {
  const IdentityProofUploadState();

  @override
  List<Object> get props => [];
}

class IdentityProofUploadInitial extends IdentityProofUploadState {
  final String fullName;

  IdentityProofUploadInitial({required this.fullName});
}

class Loading extends IdentityProofUploadState {}

class SubmitError extends IdentityProofUploadState {}

class SubmitSuccess extends IdentityProofUploadState {}
