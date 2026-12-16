// Web demo entry point (GitHub Pages). Shows the real app inside an Android
// phone or tablet frame, with a light/dark toggle. No sign-in. Not used for
// the Android build, which runs lib/main.dart.
import 'package:flutter/material.dart';
import 'app.dart';

void main() => runApp(const DemoShell());

enum _Device {
  phone('Phone', Size(412, 892), 36),
  tablet('Tablet', Size(800, 1280), 24);

  const _Device(this.label, this.size, this.radius);
  final String label;
  final Size size;
  final double radius;
}

class DemoShell extends StatefulWidget {
  const DemoShell({super.key});
  @override
  State<DemoShell> createState() => _DemoShellState();
}

class _DemoShellState extends State<DemoShell> {
  _Device _device = _Device.phone;
  bool _dark = false;

  @override
  Widget build(BuildContext context) {
    final controlsTheme = ThemeData(
      useMaterial3: true,
      brightness: _dark ? Brightness.dark : Brightness.light,
      colorSchemeSeed: const Color(0xFF0F6E6E),
    );
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Pet Hub demo',
      theme: controlsTheme,
      home: Scaffold(
        backgroundColor: _dark ? const Color(0xFF05070C) : const Color(0xFFE9E4D8),
        body: SafeArea(
          child: Column(children: [
            Padding(
              padding: const EdgeInsets.all(12),
              child: Wrap(
                spacing: 16,
                runSpacing: 8,
                crossAxisAlignment: WrapCrossAlignment.center,
                alignment: WrapAlignment.center,
                children: [
                  const Text('Pet Hub — Android demo',
                      style: TextStyle(fontWeight: FontWeight.w600)),
                  SegmentedButton<_Device>(
                    segments: [
                      for (final d in _Device.values)
                        ButtonSegment(
                          value: d,
                          label: Text(d.label),
                          icon: Icon(d == _Device.phone
                              ? Icons.smartphone
                              : Icons.tablet_android),
                        ),
                    ],
                    selected: {_device},
                    onSelectionChanged: (s) => setState(() => _device = s.first),
                  ),
                  SegmentedButton<bool>(
                    segments: const [
                      ButtonSegment(
                          value: false,
                          label: Text('Light'),
                          icon: Icon(Icons.light_mode)),
                      ButtonSegment(
                          value: true,
                          label: Text('Dark'),
                          icon: Icon(Icons.dark_mode)),
                    ],
                    selected: {_dark},
                    onSelectionChanged: (s) => setState(() => _dark = s.first),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Center(
                child: FittedBox(
                  fit: BoxFit.contain,
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color(0xFF111111),
                        borderRadius:
                            BorderRadius.circular(_device.radius + 12),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(_device.radius),
                        child: SizedBox.fromSize(
                          size: _device.size,
                          // Each frame gets its own MediaQuery size so the app's
                          // phone/tablet breakpoint reacts to the chosen device.
                          child: MediaQuery(
                            data: MediaQueryData(size: _device.size),
                            child: PetHubApp(
                              key: ValueKey(_device),
                              themeMode:
                                  _dark ? ThemeMode.dark : ThemeMode.light,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ]),
        ),
      ),
    );
  }
}
