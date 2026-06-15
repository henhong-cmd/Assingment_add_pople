import 'package:flutter/material.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';

import 'nowplaying_screen.dart';
import 'search_screen.dart';
import 'people_screen.dart';
import 'setting_screen.dart';

class ParentScreen extends StatefulWidget {
  const ParentScreen({super.key});

  @override
  State<ParentScreen> createState() => _ParentScreenState();
}

class _ParentScreenState extends State<ParentScreen> {
  @override
  Widget build(BuildContext context) {
    return PersistentTabView(
      tabs: [
        PersistentTabConfig(
          screen: const NowplayingScreen(),
          item: ItemConfig(
            icon: const Icon(Icons.home_max_rounded),
            title: "Home",
            activeForegroundColor: Theme.of(context).colorScheme.primary,
            inactiveForegroundColor: Colors.grey,
          ),
        ),
        PersistentTabConfig(
          screen: const SearchScreen(),
          item: ItemConfig(
            icon: const Icon(Icons.search_rounded),
            title: "Search",
            activeForegroundColor: Theme.of(context).colorScheme.primary,
            inactiveForegroundColor: Colors.grey,
          ),
        ),
        PersistentTabConfig(
          screen: const PeopleScreen(),
          item: ItemConfig(
            icon: const Icon(Icons.people_alt_rounded),
            title: "People",
            activeForegroundColor: Theme.of(context).colorScheme.primary,
            inactiveForegroundColor: Colors.grey,
          ),
        ),
        PersistentTabConfig(
          screen: const SettingScreen(),
          item: ItemConfig(
            icon: const Icon(Icons.settings_suggest_rounded),
            title: "Settings",
            activeForegroundColor: Theme.of(context).colorScheme.primary,
            inactiveForegroundColor: Colors.grey,
          ),
        ),
      ],
      navBarBuilder: (NavBarConfig config) {
        return Style1BottomNavBar(
          navBarConfig: config,
          navBarDecoration: NavBarDecoration(
            color: Theme.of(context).colorScheme.onInverseSurface,
          ),
        );
      },
    );
  }
}
