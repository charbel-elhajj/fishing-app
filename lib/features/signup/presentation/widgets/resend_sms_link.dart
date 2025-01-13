import 'package:click_and_fish/core/style/colors.dart';
import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/core/widgets/custom_text.dart';
import 'package:click_and_fish/core/widgets/error_container.dart';
import 'package:click_and_fish/core/widgets/hyper_link.dart';
import 'package:click_and_fish/features/signup/presentation/bloc/phone_confirmation_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ResendSmsLink extends StatelessWidget {
  const ResendSmsLink({
    required this.hasError,
    required this.canSendSms,
    super.key,
  });

  final bool hasError;
  final bool canSendSms;

  @override
  Widget build(BuildContext context) {
    if (hasError) {
      return ErrorContainer(errorMessage: 'phone_confirmation.sms_error'.tr(context));
    }
    if (canSendSms) {
      return HyperLink(
        'phone_confirmation.sms_link'.tr(context),
        callback: () => BlocProvider.of<PhoneConfirmationBloc>(context).add(ResendLinkPushed()),
      );
    }
    return CustomText(
      'phone_confirmation.already_sent'.tr(context),
      copyWith: TextStyle(color: greyTextColor),
    );
  }
}
