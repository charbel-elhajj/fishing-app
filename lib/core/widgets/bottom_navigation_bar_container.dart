import 'package:click_and_fish/core/cubits/bottom_navigation_bar_cubit.dart';
import 'package:click_and_fish/core/cubits/redirection_cubit.dart';
import 'package:click_and_fish/features/chat/presentation/views/chat_main_view.dart';
import 'package:click_and_fish/features/profile/presentation/views/profile_menu_view.dart';
import 'package:click_and_fish/features/publish/presentation/views/publish_integration_view.dart';
import 'package:click_and_fish/features/trip_search/presentation/views/search_view.dart';
import 'package:click_and_fish/features/trips/presentation/views/user_trips_view.dart';
import 'package:click_and_fish/injection_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:click_and_fish/core/utils/extensions.dart';

class BottomNavigationBarContainer extends StatelessWidget {
  const BottomNavigationBarContainer({super.key});

  static const routeName = '/main';

  @override
  Widget build(BuildContext context) {
    final controller = PersistentTabController();

    return BlocProvider(
      create: (context) => getIt<BottomNavigationBarCubit>(),
      child: BlocListener<RedirectionCubit, RedirectionState>(
        listener: (context, state) async {
          if (state is NavigatingToView) {
            Navigator.of(context).pushNamed(state.route, arguments: state.arguments);
            controller.jumpToTab(0);
          }
        },
        child: PersistentTabView(
          onTabChanged: getIt<BottomNavigationBarCubit>().updateState,
          controller: controller,
          tabs: [
            PersistentTabConfig(
              screen: SearchView(),
              item: _generateItemConfig(
                context: context,
                icon: const Icon(Icons.search),
                title: 'bottom_nav_bar.search'.tr(context),
              ),
            ),
            PersistentTabConfig(
              screen: const PublishIntegrationView(),
              item: _generateItemConfig(
                context: context,
                icon: const Icon(Icons.add_circle_outline),
                title: 'bottom_nav_bar.publish'.tr(context),
              ),
            ),
            PersistentTabConfig(
              screen: UserTripsView(),
              item: _generateLogoItemConfig(
                context: context,
                title: 'bottom_nav_bar.trips'.tr(context),
              ),
            ),
            PersistentTabConfig(
              screen: const ChatMainView(),
              item: _generateItemConfig(
                context: context,
                icon: const Icon(Icons.chat_bubble_outline_outlined),
                title: 'bottom_nav_bar.chat'.tr(context),
              ),
            ),
            PersistentTabConfig(
              screen: const ProfileMenuView(),
              item: _generateItemConfig(
                context: context,
                icon: const Icon(Icons.person),
                title: 'bottom_nav_bar.profile'.tr(context),
              ),
            ),
          ],
          navBarBuilder: (navBarConfig) => Style1BottomNavBar(navBarConfig: navBarConfig),
        ),
      ),
    );
  }

  ItemConfig _generateItemConfig({required BuildContext context, required String title, required Icon icon}) {
    return ItemConfig(
      icon: icon,
      title: title,
      activeForegroundColor: Theme.of(context).primaryColor,
      inactiveForegroundColor: Theme.of(context).disabledColor,
    );
  }

  Widget _generateLogo({required BuildContext context, required bool isActive}) {
    return SvgPicture.asset(
      'assets/images/svg/logo-icon.svg',
      height: 24,
      theme: SvgTheme(currentColor: isActive ? Theme.of(context).primaryColor : Theme.of(context).disabledColor),
      colorFilter: ColorFilter.mode(
        isActive ? Theme.of(context).primaryColor : Theme.of(context).disabledColor,
        BlendMode.srcIn,
      ),
    );
  }

  ItemConfig _generateLogoItemConfig({required BuildContext context, required String title}) {
    return ItemConfig(
      icon: _generateLogo(context: context, isActive: true),
      inactiveIcon: _generateLogo(context: context, isActive: false),
      title: title,
      activeForegroundColor: Theme.of(context).primaryColor,
      inactiveForegroundColor: Theme.of(context).disabledColor,
    );
  }
}
