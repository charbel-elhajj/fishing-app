import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/core/widgets/custom_text.dart';
import 'package:click_and_fish/core/widgets/error_container.dart';
import 'package:click_and_fish/core/widgets/loader.dart';
import 'package:click_and_fish/features/chat/presentation/bloc/chat_main_bloc.dart';
import 'package:click_and_fish/injection_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ChatMainView extends StatelessWidget {
  const ChatMainView({super.key});

  static const routeName = '/main/profile/chat';

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<ChatMainBloc>()..add(PageLoaded()),
      child: BlocBuilder<ChatMainBloc, ChatMainState>(
        builder: (context, state) {
          return Scaffold(
            body: SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: _buildBody(context, state),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildBody(BuildContext context, ChatMainState state) {
    if (state is ChatMainSuccess) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomText(
            'chat_main.empty.title'.tr(context),
            type: TextType.h1,
          ),
          SizedBox(height: 24.0),
          CustomText('chat_main.empty.body'.tr(context)),
        ],
      );
    } else if (state is ChatMainFailure) {
      return Center(
        child: ErrorContainer(
          errorMessage: 'chat_main.error'.tr(context),
        ),
      );
    } else {
      return Center(child: Loader());
    }
  }
}
