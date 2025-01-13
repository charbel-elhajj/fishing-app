import 'dart:async';
import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:click_and_fish/core/utils/compress_image.dart';
import 'package:click_and_fish/core/utils/enums.dart';
import 'package:click_and_fish/features/boats/domain/entities/boat_form_request.dart';
import 'package:equatable/equatable.dart';
import 'package:image_picker/image_picker.dart';

part 'boat_photos_input_event.dart';
part 'boat_photos_input_state.dart';

class BoatPhotosInputBloc extends Bloc<BoatPhotosInputEvent, BoatPhotosInputState> {
  BoatPhotosInputBloc() : super(Loading()) {
    on<PageLoaded>(_onPageLoaded);
    on<BoatPhotosSubmitted>(_onBoatPhotosSubmitted);
    on<UploadBoxPressed>(_onUploadBoxPressed);
    on<DeleteButtonPressed>(_onDeleteButtonPressed);
    on<UploadMethodSelected>(_onUploadMethodSelected);
  }

  final picker = ImagePicker();

  FutureOr<void> _onPageLoaded(PageLoaded event, Emitter<BoatPhotosInputState> emit) {
    emit(AddingPhotos(request: event.request, photos: []));
  }

  FutureOr<void> _onBoatPhotosSubmitted(BoatPhotosSubmitted event, Emitter<BoatPhotosInputState> emit) {
    if (state is AddingPhotos) {
      final currentState = state as AddingPhotos;

      if (currentState.hasPhotos) {
        final files = currentState.photos.map((p) => File(p.path)).toList();
        emit(TransitioningToPreview(request: currentState.request.copyWith(photos: files)));
      } else {
        emit(Skipping());
      }
      emit(currentState);
    }
  }

  FutureOr<void> _onUploadBoxPressed(UploadBoxPressed event, Emitter<BoatPhotosInputState> emit) async {
    if (state is AddingPhotos) {
      final currentState = state as AddingPhotos;
      if (!currentState.hasReachedLimit) {
        emit(SelectingUpladMethod(photos: currentState.photos, request: currentState.request));
        emit(currentState);
      }
    }
  }

  FutureOr<void> _onDeleteButtonPressed(DeleteButtonPressed event, Emitter<BoatPhotosInputState> emit) {
    if (state is AddingPhotos) {
      final currentState = state as AddingPhotos;

      emit(AddingPhotos(
        request: currentState.request,
        photos: [...currentState.photos]..removeAt(event.index),
      ));
    }
  }

  FutureOr<void> _onUploadMethodSelected(UploadMethodSelected event, Emitter<BoatPhotosInputState> emit) async {
    if (state is AddingPhotos) {
      final currentState = state as AddingPhotos;
      final source = event.method == ImageUploadMethod.gallery ? ImageSource.gallery : ImageSource.camera;
      final file = await picker.pickImage(source: source);
      if (file != null) {
        final compressedImage = await _compressImage(file);

        if (compressedImage != null) {
          emit(AddingPhotos(
            request: currentState.request,
            photos: [...currentState.photos, File(compressedImage.path)],
          ));
        } else {
          emit(UploadError(photos: currentState.photos, request: currentState.request));
          emit(currentState);
        }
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
}
