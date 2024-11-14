import 'package:click_and_fish/core/cubits/redirection_cubit.dart';
import 'package:click_and_fish/core/style/colors.dart';
import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/core/widgets/custom_text.dart';
import 'package:click_and_fish/features/publish/presentation/views/boat_selection_view.dart';
import 'package:click_and_fish/features/publish/presentation/widgets/safety_item_list_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PublishInformationView extends StatelessWidget {
  const PublishInformationView({super.key});

  static const routeName = '/main/publish/info';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: Container(
        padding: EdgeInsets.all(8.0),
        width: double.infinity,
        child: OutlinedButton(
          onPressed: () => BlocProvider.of<RedirectionCubit>(context).navigateTo(
            BoatSelectionView.routeName,
            onPop: (result) {
              // TODO submit trip request
              print(result.runtimeType);
            },
          ),
          child: Text('publish_info.cta'.tr(context)),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 32.0),
              color: secondaryColor,
              child: CustomText(
                'publish_info.title'.tr(context),
                type: TextType.h1,
              ),
            ),
            Padding(
              padding: EdgeInsets.all(16.0),
              child: CustomText(
                'publish_info.subtitle'.tr(context),
                type: TextType.h4,
                copyWith: TextStyle(color: greyTextColor, fontWeight: FontWeight.bold),
              ),
            ),
            ...SafetyItemType.values.map(
              (type) => Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: SafetyItemsListTile(
                  type: type,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
