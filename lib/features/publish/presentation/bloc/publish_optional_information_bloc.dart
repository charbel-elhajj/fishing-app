import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:click_and_fish/core/cubits/redirection_cubit.dart';
import 'package:click_and_fish/core/cubits/user_cubit.dart';
import 'package:click_and_fish/core/entities/user_details.dart';
import 'package:click_and_fish/core/usecases/usecase.dart';
import 'package:click_and_fish/features/publish/domain/usecases/check_optional_information.dart';
import 'package:click_and_fish/features/publish/domain/usecases/mark_optional_information.dart';
import 'package:equatable/equatable.dart';

part 'publish_optional_information_event.dart';
part 'publish_optional_information_state.dart';

class PublishOptionalInformationBloc extends Bloc<PublishOptionalInformationEvent, PublishOptionalInformationState> {
  PublishOptionalInformationBloc({
    required this.userCubit,
    required this.redirectionCubit,
    required this.checkOptionalInformation,
    required this.markOptionalInformation,
  }) : super(PublishOptionalInformationInitial()) {
    on<PageLoaded>(_onPageLoaded);
  }

  final UserCubit userCubit;
  final RedirectionCubit redirectionCubit;
  final CheckOptionalInformation checkOptionalInformation;
  final MarkOptionalInformation markOptionalInformation;

  FutureOr<void> _onPageLoaded(PageLoaded event, Emitter<PublishOptionalInformationState> emit) async {
    final result = await checkOptionalInformation(NoParams());
    await markOptionalInformation(NoParams());

    result.fold(
      (l) => _redirectToOptionalInformationForm(emit),
      (r) => r ? emit(TransitioningToIntegrationView()) : _redirectToOptionalInformationForm(emit),
    );
  }

  void _redirectToOptionalInformationForm(Emitter<PublishOptionalInformationState> emit) {
    emit(PublishOptionalInformationInitial());
    if (userCubit.state is UserLoggedIn) {
      if (_isComplete) {
        emit(TransitioningToIntegrationView());
      } else {
        emit(
          DisplayingMissingInformation(
            hasPhoto: _userDetails.profilePhoto != null,
            isVerified: _userDetails.hasVerifiedIdentity,
          ),
        );
      }
    } else {
      redirectionCubit.restartApp();
    }
  }

  UserDetails get _userDetails => (userCubit.state as UserLoggedIn).userDetails;
  bool get _isComplete => _userDetails.profilePhoto != null && _userDetails.hasVerifiedIdentity;
}
