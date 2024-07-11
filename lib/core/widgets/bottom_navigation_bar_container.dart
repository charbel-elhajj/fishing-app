import 'package:flutter/material.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:fish_mate/core/utils/extensions.dart';

class BottomNavigationBarContainer extends StatelessWidget {
  const BottomNavigationBarContainer({super.key});

  static const routeName = '/main';

  @override
  Widget build(BuildContext context) {
    return PersistentTabView(tabs: [
      PersistentTabConfig(
        screen: const Placeholder(),
        item: _generateItemConfig(
          context: context,
          icon: const Icon(Icons.home),
          title: 'transactions.title'.tr(context),
        ),
      ),
      PersistentTabConfig(
        screen: const Placeholder(),
        item: _generateItemConfig(
          context: context,
          icon: const Icon(Icons.account_box_outlined),
          title: 'classifiers.title'.tr(context),
        ),
      ),
      PersistentTabConfig(
        screen: const Placeholder(),
        item: _generateItemConfig(
          context: context,
          icon: const Icon(Icons.settings),
          title: 'settings.title'.tr(context),
        ),
      ),
    ], navBarBuilder: (navBarConfig) => Style1BottomNavBar(navBarConfig: navBarConfig));
  }

  ItemConfig _generateItemConfig({required BuildContext context, required String title, required Icon icon}) {
    return ItemConfig(
      icon: icon,
      title: title,
      activeForegroundColor: Theme.of(context).primaryColor,
      inactiveForegroundColor: Theme.of(context).disabledColor,
    );
  }
}
