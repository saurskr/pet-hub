import 'package:flutter/material.dart';
import 'home.dart';
import 'theme/app_theme.dart';

class PetHubApp extends StatefulWidget {
  const PetHubApp({super.key, this.themeMode = ThemeMode.system});
  final ThemeMode themeMode;
  @override
  State<PetHubApp> createState() => _PetHubAppState();
}

class _PetHubAppState extends State<PetHubApp> {
  late ThemeMode _mode = widget.themeMode;

  @override
  void didUpdateWidget(PetHubApp old) {
    super.didUpdateWidget(old);
    if (old.themeMode != widget.themeMode) _mode = widget.themeMode;
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pet Hub',
      debugShowCheckedModeBanner: false,
      theme: buildTheme(Brightness.light),
      darkTheme: buildTheme(Brightness.dark),
      themeMode: _mode,
      home: HomeShell(
        themeMode: _mode,
        onThemeMode: (m) => setState(() => _mode = m),
      ),
    );
  }
}
