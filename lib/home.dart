import 'package:flutter/material.dart';
import 'screens/placeholder_screen.dart';

class _Dest {
  const _Dest(this.label, this.icon, this.blurb);
  final String label;
  final IconData icon;
  final String blurb;
}

const _dests = [
  _Dest('Pets', Icons.pets, 'Profiles for every pet in your household.'),
  _Dest('Health', Icons.medical_services_outlined,
      'Vet visits and vaccination records.'),
  _Dest('Reminders', Icons.notifications_outlined,
      'Meds, vaccines, grooming and feeding.'),
  _Dest('Adopt', Icons.favorite_border, 'Browse pets looking for a home.'),
  _Dest('Feed', Icons.forum_outlined, 'Share moments with other pet people.'),
];

/// Bottom navigation on phones, navigation rail on wide (tablet) layouts.
class HomeShell extends StatefulWidget {
  const HomeShell({super.key, required this.themeMode, required this.onThemeMode});
  final ThemeMode themeMode;
  final ValueChanged<ThemeMode> onThemeMode;

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _i = 0;

  @override
  Widget build(BuildContext context) {
    final d = _dests[_i];
    final wide = MediaQuery.sizeOf(context).width >= 600;
    final body = PlaceholderScreen(title: d.label, icon: d.icon, blurb: d.blurb);
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      appBar: AppBar(
        title: Text(d.label),
        actions: [
          IconButton(
            tooltip: 'Toggle light/dark',
            icon: Icon(dark ? Icons.light_mode : Icons.dark_mode),
            onPressed: () =>
                widget.onThemeMode(dark ? ThemeMode.light : ThemeMode.dark),
          ),
        ],
      ),
      body: wide
          ? Row(children: [
              NavigationRail(
                selectedIndex: _i,
                onDestinationSelected: (v) => setState(() => _i = v),
                labelType: NavigationRailLabelType.all,
                destinations: [
                  for (final x in _dests)
                    NavigationRailDestination(
                        icon: Icon(x.icon), label: Text(x.label)),
                ],
              ),
              const VerticalDivider(width: 1),
              Expanded(child: body),
            ])
          : body,
      bottomNavigationBar: wide
          ? null
          : NavigationBar(
              selectedIndex: _i,
              onDestinationSelected: (v) => setState(() => _i = v),
              destinations: [
                for (final x in _dests)
                  NavigationDestination(icon: Icon(x.icon), label: x.label),
              ],
            ),
    );
  }
}
