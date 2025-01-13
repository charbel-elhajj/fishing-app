part of 'profile_picture_input_bloc.dart';

class ProfilePictureInputState extends Equatable {
  const ProfilePictureInputState();

  @override
  List<Object> get props => [];
}

class ProfilePictureInputInitial extends ProfilePictureInputState {
  final XFile? photo;

  ProfilePictureInputInitial({this.photo});

  @override
  List<Object> get props => [photo?.path ?? ''];

  bool get hasPhoto => photo != null;
}

class UploadError extends ProfilePictureInputState {}

class SubmitError extends ProfilePictureInputState {}

class SubmitSuccess extends ProfilePictureInputState {}

class Loading extends ProfilePictureInputState {}
