import 'package:fish_mate/core/utils/extensions.dart';
import 'package:fish_mate/core/widgets/error_container.dart';
import 'package:fish_mate/core/widgets/loader.dart';
import 'package:fish_mate/features/profile/presentation/bloc/profile_menu_bloc.dart';
import 'package:fish_mate/features/profile/presentation/widgets/account_menu.dart';
import 'package:fish_mate/features/profile/presentation/widgets/personal_information_menu.dart';
import 'package:fish_mate/injection_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProfileMenuView extends StatelessWidget {
  const ProfileMenuView({super.key});

  static const routeName = '/main/profile';

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<ProfileMenuBloc>()..add(PageLoaded()),
      child: BlocBuilder<ProfileMenuBloc, ProfileMenuState>(
        builder: (context, state) {
          if (state is ProfileMenuBrowsing) {
            return DefaultTabController(
              initialIndex: 0,
              length: 2,
              child: Scaffold(
                appBar: AppBar(
                  title: TabBar(
                    tabs: <Widget>[
                      Tab(text: 'profile.personal_information.title'.tr(context)),
                      Tab(text: 'profile.account.title'.tr(context)),
                    ],
                  ),
                ),
                body: SafeArea(
                  child: TabBarView(
                    children: <Widget>[
                      PersonalInformationMenu(profile: state.profile),
                      AccountMenu(profile: state.profile),
                    ],
                  ),
                ),
              ),
            );
          } else {
            return Scaffold(
              body: Center(
                child: state is ProfileMenuFailure
                    ? ErrorContainer(errorMessage: 'profile.loading_error'.tr(context))
                    : Loader(),
              ),
            );
          }
        },
      ),
    );
  }
}
