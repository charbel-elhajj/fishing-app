part of 'boat_photos_input_bloc.dart';

class BoatPhotosInputEvent extends Equatable {
  const BoatPhotosInputEvent();

  @override
  List<Object> get props => [];
}

class PageLoaded extends BoatPhotosInputEvent {
  final BoatFormRequest request;

  PageLoaded(this.request);
}

class BoatPhotosSubmitted extends BoatPhotosInputEvent {}

class DeleteButtonPressed extends BoatPhotosInputEvent {
  final int index;

  DeleteButtonPressed(this.index);
}

class UploadBoxPressed extends BoatPhotosInputEvent {}

class UploadMethodSelected extends BoatPhotosInputEvent {
  final ImageUploadMethod method;

  UploadMethodSelected(this.method);
}
