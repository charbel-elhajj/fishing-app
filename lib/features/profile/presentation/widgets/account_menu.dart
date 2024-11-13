import 'package:click_and_fish/core/style/colors.dart';
import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/features/profile/domain/entities/profile.dart';
import 'package:click_and_fish/features/profile/presentation/bloc/profile_menu_bloc.dart';
import 'package:click_and_fish/features/profile/presentation/widgets/menu_list_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AccountMenu extends StatelessWidget {
  const AccountMenu({required this.profile, super.key});

  final Profile profile;

  @override
  Widget build(BuildContext context) {
    final divider = Divider(color: greyColor);
    return ListView(
      padding: EdgeInsets.symmetric(horizontal: 16.0),
      children: [
        MenuListTile(
          callback: () {},
          text: 'profile.account.reviews'.tr(context),
        ),
        divider,
        MenuListTile(
          callback: () {},
          text: 'profile.account.notifications'.tr(context),
        ),
        MenuListTile(
          callback: () {},
          text: 'profile.account.password'.tr(context),
        ),
        MenuListTile(
          callback: () {},
          text: 'profile.account.address'.tr(context),
        ),
        divider,
        MenuListTile(
          callback: () {},
          text: 'profile.account.payment_methods'.tr(context),
        ),
        MenuListTile(
          callback: () {},
          text: 'profile.account.payments_and_refunds'.tr(context),
        ),
        divider,
        MenuListTile(
          callback: () {},
          text: 'profile.account.help'.tr(context),
        ),
        MenuListTile(
          callback: () {},
          text: 'profile.account.conditions_of_use'.tr(context),
        ),
        MenuListTile(
          callback: () {},
          text: 'profile.account.licenses'.tr(context),
        ),
        MenuListTile(
          callback: () {},
          text: 'profile.account.payments_and_refunds'.tr(context),
        ),
        divider,
        MenuListTile(
          callback: () => BlocProvider.of<ProfileMenuBloc>(context).add(LogoutButtonPushed()),
          text: 'profile.account.logout'.tr(context),
          isDanger: true,
        ),
        MenuListTile(
          callback: () => BlocProvider.of<ProfileMenuBloc>(context).add(DeleteAccountButtonPushed()),
          text: 'profile.account.close_account'.tr(context),
          isDanger: true,
        ),
      ],
    );
  }
}
