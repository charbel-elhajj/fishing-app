part of 'boat_photos_preview_bloc.dart';

class BoatPhotosPreviewState extends Equatable {
  const BoatPhotosPreviewState();

  @override
  List<Object> get props => [];
}

class Loading extends BoatPhotosPreviewState {}

class DisplayingImages extends BoatPhotosPreviewState {
  final BoatFormRequest request;

  DisplayingImages({required this.request});

  List<File> get images => request.photos ?? [];

  @override
  List<Object> get props => images;
}

class DisplayingDeleteDialog extends DisplayingImages {
  final int index;

  DisplayingDeleteDialog({
    required this.index,
    required super.request,
  });
}
