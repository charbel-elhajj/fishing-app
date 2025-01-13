import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/features/publish/presentation/bloc/publish_information_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PublishInformationCta extends StatelessWidget {
  const PublishInformationCta({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: SizedBox(
        width: double.infinity,
        child: OutlinedButton(
          onPressed: () => BlocProvider.of<PublishInformationBloc>(context).add(TripSubmitted()),
          child: Text('publish_info.submit_cta'.tr(context)),
        ),
      ),
    );
  }
}
