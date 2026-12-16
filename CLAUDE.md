# Pet Hub

Flutter app, **Android only** (the `web` platform exists solely for the GitHub Pages demo).

- Material 3, light and dark via `ThemeMode`. Colours are ported from saurskr/design-system `tokens/tokens.css` into `lib/theme/tokens.dart`; keep them in sync rather than inventing new colours.
- The demo (`lib/main_demo.dart`) must stay sign-in free and show the Android layout with a phone/tablet choice and a light/dark toggle. We use a small custom frame, not the `device_preview` package: v3 only works in debug/profile builds and has no in-app toolbar.
- Build the demo with `--no-web-resources-cdn` (CanvasKit is bundled, no gstatic dependency).
- Before a PR: `flutter analyze` and `flutter test`.
- Scope is deliberately small: new features start as placeholder screens in `lib/screens/`.
