import 'package:equatable/equatable.dart';

abstract class Failure extends Equatable {
  const Failure();

  @override
  List<Object?> get props => [];
}

// General failures
class ServerFailure extends Failure {}

class CountryDetectionFailure extends Failure {}

class LocationPermissionFailure extends Failure {}

class LocalDBFailure extends Failure {}

class LocalCommmunicationFailure extends Failure {}

class IncompleteSignupFormFailure extends Failure {}

class AuthenticationFailure extends Failure {}

class EndSessionFailure extends Failure {}

class ProfileDeletionFailure extends Failure {}

class SendEmailConfirmationFailure extends Failure {}

class MissingParamsFailure extends Failure {}

class AddressSearchFailure extends Failure {}
