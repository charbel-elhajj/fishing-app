import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'signup_submission_event.dart';
part 'signup_submission_state.dart';

class SignupSubmissionBloc extends Bloc<SignupSubmissionEvent, SignupSubmissionState> {
  SignupSubmissionBloc() : super(SignupSubmissionInitial()) {
    on<SignupSubmissionEvent>((event, emit) {
      // TODO: implement event handler
    });
  }
}
