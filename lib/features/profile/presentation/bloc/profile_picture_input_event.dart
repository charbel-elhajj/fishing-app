part of 'profile_picture_input_bloc.dart';

class ProfilePictureInputEvent extends Equatable {
  const ProfilePictureInputEvent();

  @override
  List<Object> get props => [];
}

class UploadMethodSelected extends ProfilePictureInputEvent {
  final ImageUploadMethod method;

  UploadMethodSelected(this.method);
}

class SubmitButtonPressed extends ProfilePictureInputEvent {}
