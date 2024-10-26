import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/core/widgets/custom_text.dart';
import 'package:click_and_fish/core/widgets/loader.dart';
import 'package:click_and_fish/features/connection/presentation/bloc/connection_method_bloc.dart';
import 'package:click_and_fish/features/connection/presentation/widgets/connection_options.dart';
import 'package:click_and_fish/features/connection/presentation/widgets/connection_switch.dart';
import 'package:click_and_fish/features/signup/presentation/views/signup_integration_view.dart';
import 'package:click_and_fish/injection_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ConnectionMethodView extends StatelessWidget {
  const ConnectionMethodView({super.key});

  static const routeName = '/connection/method-selection';

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as List;
    final action = args[0] as String;

    return BlocProvider(
      create: (context) => getIt<ConnectionMethodBloc>()..add(PageLoaded(action)),
      child: Scaffold(
        appBar: AppBar(),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: BlocListener<ConnectionMethodBloc, ConnectionMethodState>(
            listener: (context, state) {
              if (state is Transitionning) {
                Navigator.pushNamedAndRemoveUntil(context, SignupIntegrationView.routeName, (_) => false);
              }
            },
            child: BlocBuilder<ConnectionMethodBloc, ConnectionMethodState>(
              builder: (context, state) {
                if (state is ConnectionMethodInitial) {
                  return Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        'connection_method_selection.${action}_title'.tr(context),
                        type: TextType.h1,
                      ),
                      ConnectionOptions(action: state.action),
                      ConnectionSwitch(action: state.action),
                      Container(),
                      Container(),
                    ],
                  );
                }

                return Center(child: Loader());
              },
            ),
          ),
        ),
      ),
    );
  }
}
