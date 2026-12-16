# Pet Hub

An Android app for pet owners, built with Flutter (Material 3, light and dark themes).

Planned areas (all placeholder screens for now): pet profiles, vet and vaccination records, reminders, adoption listings, and a social feed.

## Live demo

The demo shows the real app inside an Android phone or tablet frame, with a light/dark toggle. No sign-in.

https://saurskr.github.io/pet-hub/

It is built from `lib/main_demo.dart` and deployed by `.github/workflows/pages.yml` on every push to `main`. One-time setup: in the repo settings, set **Pages > Source** to **GitHub Actions**.

## Run it

```sh
flutter pub get
flutter run                          # Android device or emulator
flutter run -d chrome -t lib/main_demo.dart   # the web demo
flutter test
```

## Layout

- `lib/main.dart`: Android entry point.
- `lib/main_demo.dart`: web demo entry point (device frame and toggles only; the app itself is unchanged).
- `lib/app.dart`, `lib/home.dart`: app shell. Bottom navigation on phones, navigation rail from 600 px wide.
- `lib/theme/`: Material 3 theme. Colours come from [saurskr/design-system](https://github.com/saurskr/design-system) tokens (Warm Paper for light, Midnight for dark).
- `lib/screens/`: placeholder screens.
