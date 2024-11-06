part of 'publish_optional_information_bloc.dart';

class PublishOptionalInformationState extends Equatable {
  const PublishOptionalInformationState();

  @override
  List<Object> get props => [];
}

class PublishOptionalInformationInitial extends PublishOptionalInformationState {}

class DisplayingMissingInformation extends PublishOptionalInformationState {
  final bool hasPhoto;
  final bool isVerified;

  DisplayingMissingInformation({
    required this.hasPhoto,
    required this.isVerified,
  });

  @override
  List<Object> get props => [hasPhoto, isVerified];
}

class TransitionningToIntegrationView extends PublishOptionalInformationState {}
