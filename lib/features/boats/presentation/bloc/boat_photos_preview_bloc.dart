import 'dart:async';
import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:click_and_fish/features/boats/domain/entities/boat_form_request.dart';
import 'package:equatable/equatable.dart';

part 'boat_photos_preview_event.dart';
part 'boat_photos_preview_state.dart';

class BoatPhotosPreviewBloc extends Bloc<BoatPhotosPreviewEvent, BoatPhotosPreviewState> {
  BoatPhotosPreviewBloc() : super(Loading()) {
    on<PageLoaded>(_onPageLoaded);
    on<DeleteButtonPushed>(_onDeleteButtonPushed);
    on<DeleteCanceled>(_onDeleteCanceled);
    on<DeleteConfirmed>(_onDeleteConfirmed);
  }

  FutureOr<void> _onPageLoaded(PageLoaded event, Emitter<BoatPhotosPreviewState> emit) {
    emit(DisplayingImages(request: event.request));
  }

  FutureOr<void> _onDeleteButtonPushed(DeleteButtonPushed event, Emitter<BoatPhotosPreviewState> emit) {
    if (state is DisplayingImages) {
      final currentState = state as DisplayingImages;

      emit(DisplayingDeleteDialog(index: event.index, request: currentState.request));
    }
  }

  FutureOr<void> _onDeleteCanceled(DeleteCanceled event, Emitter<BoatPhotosPreviewState> emit) {
    if (state is DisplayingImages) {
      final currentState = state as DisplayingImages;

      emit(DisplayingImages(request: currentState.request));
    }
  }

  FutureOr<void> _onDeleteConfirmed(DeleteConfirmed event, Emitter<BoatPhotosPreviewState> emit) {
    if (state is DisplayingDeleteDialog) {
      final currentState = state as DisplayingDeleteDialog;
      final images = currentState.request.photos;
      images?.removeAt(currentState.index);
      final request = currentState.request.copyWith(photos: images);

      emit(DisplayingImages(request: request));
    }
  }
}
