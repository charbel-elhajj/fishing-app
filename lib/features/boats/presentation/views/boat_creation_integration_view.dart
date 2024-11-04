import 'package:click_and_fish/core/widgets/loader.dart';
import 'package:flutter/material.dart';

class BoatCreationIntegrationView extends StatelessWidget {
  const BoatCreationIntegrationView({super.key});

  static const routeName = '/boat-form/submit';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Loader(),
      ),
    );
  }
}
