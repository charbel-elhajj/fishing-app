import 'package:click_and_fish/core/style/colors.dart';
import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/features/connection/presentation/bloc/connection_method_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

class ConnectionOptions extends StatelessWidget {
  const ConnectionOptions({required this.action, super.key});

  final String action;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () => BlocProvider.of<ConnectionMethodBloc>(context).add(EmailButtonPushed()),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.email_outlined, color: Theme.of(context).primaryColor),
                const SizedBox(width: 10),
                Text('connection_method_selection.${action}_by_email'.tr(context)),
              ],
            ),
          ),
        ),
        const SizedBox(height: 10),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () => BlocProvider.of<ConnectionMethodBloc>(context).add(GoogleButtonPushed()),
            style: ButtonStyle(
              foregroundColor: WidgetStateProperty.all(googleForegroundColor),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                SvgPicture.asset('assets/images/svg/google-logo.svg', height: 20.0),
                const SizedBox(width: 10),
                Text('connection_method_selection.${action}_with_google'.tr(context)),
              ],
            ),
          ),
        ),
        const SizedBox(height: 10),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () => BlocProvider.of<ConnectionMethodBloc>(context).add(FacebookButtonPushed()),
            style: ButtonStyle(
              backgroundColor: WidgetStateProperty.all(facebookColor),
              foregroundColor: WidgetStateProperty.all(Theme.of(context).colorScheme.inversePrimary),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                SvgPicture.asset('assets/images/svg/facebook-logo.svg', height: 20.0),
                const SizedBox(width: 10),
                Text('connection_method_selection.${action}_with_facebook'.tr(context)),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
