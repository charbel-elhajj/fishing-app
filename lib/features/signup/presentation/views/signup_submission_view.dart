import 'package:fish_mate/core/widgets/loader.dart';
import 'package:fish_mate/features/signup/presentation/bloc/signup_submission_bloc.dart';
import 'package:fish_mate/features/signup/presentation/widgets/awareness_message.dart';
import 'package:fish_mate/features/signup/presentation/widgets/signup_error_dialog.dart';
import 'package:fish_mate/injection_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignupSubmissionView extends StatelessWidget {
  SignupSubmissionView({super.key});

  static const routeName = '/connection/signup-submission';

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<SignupSubmissionBloc>()..add(PageLoaded()),
      child: Scaffold(
        body: BlocListener<SignupSubmissionBloc, SignupSubmissionState>(
          listener: (context, state) {
            if (state is SignupSubmissionFailure) {
              showDialog(
                context: context,
                builder: (_) => const SignupErrorDialog(),
                barrierDismissible: false,
              );
            }
          },
          child: BlocBuilder<SignupSubmissionBloc, SignupSubmissionState>(
            builder: (context, state) {
              if (state is SignupSubmissionSuccess) {
                return const Padding(
                  padding: EdgeInsets.all(16.0),
                  child: AwarenessMessage(),
                );
              }
              return const Center(child: Loader());
            },
          ),
        ),
      ),
    );
  }
}
