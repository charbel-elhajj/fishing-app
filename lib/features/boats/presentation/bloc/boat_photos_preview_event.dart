part of 'boat_photos_preview_bloc.dart';

class BoatPhotosPreviewEvent extends Equatable {
  const BoatPhotosPreviewEvent();

  @override
  List<Object> get props => [];
}

class PageLoaded extends BoatPhotosPreviewEvent {
  final BoatFormRequest request;

  PageLoaded(this.request);
}

class DeleteButtonPushed extends BoatPhotosPreviewEvent {
  final int index;

  DeleteButtonPushed(this.index);
}

class DeleteCanceled extends BoatPhotosPreviewEvent {}

class DeleteConfirmed extends BoatPhotosPreviewEvent {}
