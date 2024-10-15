import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/core/widgets/custom_text.dart';
import 'package:click_and_fish/features/connection/presentation/widgets/connection_cta.dart';
import 'package:click_and_fish/features/connection/presentation/widgets/connection_image.dart';
import 'package:flutter/material.dart';

class ConnectionView extends StatelessWidget {
  const ConnectionView({super.key});

  static const routeName = '/connection';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          const ConnectionImage(),
          Padding(
            padding: const EdgeInsets.only(left: 16.0, right: 16.0, top: 32.0),
            child: CustomText(
              'connection.title'.tr(context),
              type: TextType.h1,
            ),
          ),
          Expanded(child: Container()),
          const ConnectionCta(),
        ],
      ),
    );
  }
}
