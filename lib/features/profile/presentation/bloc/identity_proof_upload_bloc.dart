import 'dart:async';
import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:click_and_fish/core/utils/enums.dart';
import 'package:click_and_fish/features/profile/domain/entities/identity_proof_request.dart';
import 'package:click_and_fish/features/profile/domain/usecases/submit_identity_proof.dart';
import 'package:equatable/equatable.dart';
import 'package:file_picker/file_picker.dart';

part 'identity_proof_upload_event.dart';
part 'identity_proof_upload_state.dart';

class IdentityProofUploadBloc extends Bloc<IdentityProofUploadEvent, IdentityProofUploadState> {
  IdentityProofUploadBloc({
    required this.submitIdentityProof,
  }) : super(Loading()) {
    on<IdentityProofTypeSelected>(_onIdentityProofTypeSelected);
    on<PageLoaded>(_onPageLoaded);
  }
  final SubmitIdentityProof submitIdentityProof;

  FutureOr<void> _onIdentityProofTypeSelected(
    IdentityProofTypeSelected event,
    Emitter<IdentityProofUploadState> emit,
  ) async {
    if (state is IdentityProofUploadInitial) {
      final currentState = state as IdentityProofUploadInitial;
      emit(Loading());
      final result = await FilePicker.platform.pickFiles();
      if (result != null) {
        final file = File(result.files.single.path!);
        final request = IdentityProofRequest(
          fullName: currentState.fullName,
          idProofType: event.idProofType,
          file: file,
        );
        final response = await submitIdentityProof(request);

        response.fold((l) {
          emit(SubmitError());
          emit(currentState);
        }, (r) {
          emit(SubmitSuccess());
          emit(currentState);
        });
      } else {
        emit(currentState);
      }
    }
  }

  FutureOr<void> _onPageLoaded(PageLoaded event, Emitter<IdentityProofUploadState> emit) {
    emit(IdentityProofUploadInitial(fullName: event.fullName));
  }
}
