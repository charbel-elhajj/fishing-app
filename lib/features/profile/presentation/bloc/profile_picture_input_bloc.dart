import 'dart:async';
import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:click_and_fish/core/utils/compress_image.dart';
import 'package:click_and_fish/core/utils/enums.dart';
import 'package:click_and_fish/features/profile/domain/usecases/submit_profile_picture.dart';
import 'package:equatable/equatable.dart';
import 'package:image_picker/image_picker.dart';

part 'profile_picture_input_event.dart';
part 'profile_picture_input_state.dart';

class ProfilePictureInputBloc extends Bloc<ProfilePictureInputEvent, ProfilePictureInputState> {
  ProfilePictureInputBloc({
    required this.submitProfilePicture,
  }) : super(ProfilePictureInputInitial()) {
    on<UploadMethodSelected>(_onUploadMethodSelected);
    on<SubmitButtonPressed>(_onSubmitButtonPressed);
  }

  final SubmitProfilePicture submitProfilePicture;

  final picker = ImagePicker();

  FutureOr<void> _onUploadMethodSelected(UploadMethodSelected event, Emitter<ProfilePictureInputState> emit) async {
    final source = event.method == ImageUploadMethod.gallery ? ImageSource.gallery : ImageSource.camera;
    final currentState = state;
    final file = await picker.pickImage(source: source, preferredCameraDevice: CameraDevice.front);

    if (file != null) {
      final compressedImage = await _compressImage(file);

      if (compressedImage != null) {
        emit(ProfilePictureInputInitial(photo: compressedImage));
      } else {
        emit(UploadError());
        emit(currentState);
      }
    }
  }

  Future<XFile?> _compressImage(XFile? image) async {
    if (image == null) {
      return null;
    }
    final length = await image.length();
    if (length <= 25000000) {
      return image;
    }
    final compressedImage = await compressImage(File(image.path));
    return _compressImage(compressedImage);
  }

  FutureOr<void> _onSubmitButtonPressed(SubmitButtonPressed event, Emitter<ProfilePictureInputState> emit) async {
    if (state is ProfilePictureInputInitial) {
      final currentState = state as ProfilePictureInputInitial;
      if (currentState.hasPhoto) {
        emit(Loading());
        final file = File(currentState.photo!.path);
        final result = await submitProfilePicture(file);

        result.fold(
          (l) {
            emit(SubmitError());
            emit(currentState);
          },
          (r) {
            emit(SubmitSuccess());
            emit(currentState);
          },
        );
      }
    }
  }
}
