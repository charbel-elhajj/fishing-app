import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/features/connection/presentation/bloc/connection_bloc.dart' as bloc;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ConnectionCta extends StatelessWidget {
  const ConnectionCta({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 32.0, right: 32.0, bottom: 32.0),
      child: Column(
        children: [
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: () => BlocProvider.of<bloc.ConnectionBloc>(context).add(bloc.SignupButtonPushed()),
              child: Text('connection.signup_cta'.tr(context)),
            ),
          ),
          const SizedBox(height: 16.0),
          SizedBox(
            width: double.infinity,
            child: TextButton(
              onPressed: () => BlocProvider.of<bloc.ConnectionBloc>(context).add(bloc.LoginButtonPushed()),
              child: Text('connection.login_cta'.tr(context)),
            ),
          ),
        ],
      ),
    );
  }
}
