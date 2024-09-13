import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/core/widgets/custom_text.dart';
import 'package:click_and_fish/core/widgets/hyper_link.dart';
import 'package:click_and_fish/features/login/presentation/bloc/reset_password_confirmation_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ResendCodeLink extends StatelessWidget {
  const ResendCodeLink({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ResetPasswordConfirmationBloc, ResetPasswordConfirmationState>(
      builder: (context, state) {
        if (state is ResetPasswordConfirmationFillingForm) {
          switch (state.status) {
            case ResendCodeStatuses.resendable:
              return HyperLink(
                'reset_password_confirmation.resend_link'.tr(context),
                callback: () => BlocProvider.of<ResetPasswordConfirmationBloc>(context).add(CodeResendRequested()),
              );
            case ResendCodeStatuses.waiting:
              return CustomText('reset_password_confirmation.count_down_text'.tr(context, translationParams: {
                'seconds': state.secondsCount.toString(),
              }));
            case ResendCodeStatuses.blocked:
              return CustomText('reset_password_confirmation.already_sent_text'.tr(context));
            case ResendCodeStatuses.error:
              return CustomText('reset_password_confirmation.resend_problem_text'.tr(context));
          }
        }
        return Container();
      },
    );
  }
}
