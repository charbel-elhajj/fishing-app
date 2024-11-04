part of 'boat_photos_input_bloc.dart';

sealed class BoatPhotosInputState extends Equatable {
  const BoatPhotosInputState();

  @override
  List<Object> get props => [];
}

class Loading extends BoatPhotosInputState {}

class Skipping extends BoatPhotosInputState {}

class TransitioningToPreview extends BoatPhotosInputState {
  final BoatFormRequest request;

  TransitioningToPreview({required this.request});
}

class AddingPhotos extends BoatPhotosInputState {
  final List<File> photos;
  final BoatFormRequest request;

  AddingPhotos({
    required this.request,
    required this.photos,
  });

  @override
  List<Object> get props => [photos, photos.length];

  bool get hasPhotos => photos.isNotEmpty;
  bool get hasReachedLimit => photos.length >= 4;
}

class SelectingUpladMethod extends AddingPhotos {
  SelectingUpladMethod({required super.request, required super.photos});
}

class UploadError extends AddingPhotos {
  UploadError({required super.request, required super.photos});
}
