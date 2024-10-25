import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/core/widgets/custom_text.dart';
import 'package:click_and_fish/core/widgets/hyper_link.dart';
import 'package:click_and_fish/features/connection/presentation/views/connection_method_view.dart';
import 'package:flutter/material.dart';

class ConnectionSwitch extends StatelessWidget {
  const ConnectionSwitch({required this.action, super.key});

  final String action;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomText(
          'connection_method_selection.${nextAction}_question'.tr(context),
          type: TextType.h3,
        ),
        HyperLink(
          'connection_method_selection.${nextAction}_link'.tr(context),
          callback: () {
            Navigator.of(context).pushReplacementNamed(ConnectionMethodView.routeName, arguments: [nextAction]);
          },
        ),
      ],
    );
  }

  String get nextAction => action == 'signup' ? 'login' : 'signup';
}
