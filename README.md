# VIO CITY

Uber-style rider and captain app built with Flutter. This version includes a premium dark visual refresh, the final VIO CITY logo, animated onboarding/auth screens, and an in-app **Learn** module.

## What changed

- Final brand logo wired into splash, welcome, auth, home and Learn headers.
- Premium dark design system: deep black surfaces, red/orange/yellow accents, glass cards, soft glow and refined spacing.
- Animated splash, staggered welcome cards, auth form entrances and ride selection transitions.
- Code-drawn city hero artwork (no external image download required).
- New **Learn** module with rider, captain and safety lessons, progress, filters and lesson detail sheets.
- Bottom navigation for Home, Learn, Trips and Alerts.
- Cleaner Flutter theme and analyzer output.

## Design system

- `lib/core/theme/app_theme.dart` — brand colors and Material theme.
- `lib/core/theme/vio_design_system.dart` — logo, ambient background, entrance animation, glass card, buttons, fields and bottom navigation.
- `lib/core/widgets/vio_artwork.dart` — code-drawn hero and lesson artwork.

## Screens

| Screen | Purpose |
|---|---|
| Splash | Animated logo intro and brand reveal |
| Welcome | Premium onboarding with feature highlights and rider/captain entry |
| Rider auth | Login and signup with branded form fields |
| Captain auth | Login and signup for captains |
| Home | Pickup/destination, ride type, fare and booking |
| Learn | Rider, captain and safety lessons with progress |

## Run

```bash
flutter pub get
flutter run
```

Web:

```bash
flutter run -d chrome --web-port=8085
```

Release APK:

```bash
flutter build apk --release
```

## Backend

The app uses the existing VIO CITY backend at `https://uber-backend-6y2q.onrender.com`.

## Notes

- The generated image service was unavailable during this pass, so the hero and lesson visuals are drawn in Flutter code.
- `assets/logo/vio_logo_final.png` is the final brand logo.
