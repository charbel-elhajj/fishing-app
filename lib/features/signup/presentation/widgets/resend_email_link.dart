import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/core/widgets/custom_text.dart';
import 'package:click_and_fish/core/widgets/error_container.dart';
import 'package:click_and_fish/core/widgets/hyper_link.dart';
import 'package:click_and_fish/features/signup/presentation/bloc/email_confirmation_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ResendEmailLink extends StatelessWidget {
  const ResendEmailLink({
    super.key,
    this.alreadySent = false,
    this.hasError = false,
  });

  final bool alreadySent;
  final bool hasError;

  @override
  Widget build(BuildContext context) {
    if (hasError) {
      return ErrorContainer(errorMessage: 'email_confirmation.resend_error'.tr(context));
    } else if (alreadySent) {
      return CustomText('email_confirmation.already_sent'.tr(context));
    } else {
      return HyperLink(
        'email_confirmation.resend'.tr(context),
        isBold: true,
        callback: () => BlocProvider.of<EmailConfirmationBloc>(context).add(ResendEmailPushed()),
      );
    }
  }
}
