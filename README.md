# Flighty × Flutter

A pixel-faithful Flutter recreation of the Flighty home screen — satellite globe, glowing great-circle route, airport chips, draggable "My Flights" sheet, and the full flight detail view (arrival banner, gate pills, delay histogram, "Where's My Plane?").

Built as a response to the Expo + `@rnmapbox/maps` demo circulating on X. This uses `mapbox_maps_flutter` — Mapbox's **official first-party Flutter SDK** — which wraps the **same native iOS/Android map engines** as `@rnmapbox/maps`. Identical renderer, so the comparison is purely about the UI layer. And the UI layer is where Flutter shines.

> Demo/educational UI study. "Flighty" and the reference design belong to Flighty LLC — this is not affiliated with or endorsed by them, and it isn't a shippable product.

## Setup

1. Scaffold platform folders (this repo ships only `lib/` + `pubspec.yaml`):

   ```bash
   flutter create . --platforms=ios,android
   flutter pub get
   ```

2. Get a free Mapbox **public token** (`pk.…`) from account.mapbox.com. For downloading the native SDK you also need a **secret token** (`sk.…` with `Downloads:Read` scope) configured per the `mapbox_maps_flutter` install docs:
   - **Android**: add the secret token to `~/.gradle/gradle.properties` as `MAPBOX_DOWNLOADS_TOKEN=sk.…`
   - **iOS**: add it to `~/.netrc` for `api.mapbox.com`

3. Android: `minSdkVersion 21+` (Mapbox v11 requirement). iOS: iOS 12+.

4. Run with the public token injected at build time (never commit it):

   ```bash
   flutter run --dart-define=MAPBOX_TOKEN=pk.your_token_here
   ```

## Structure

```
lib/
  main.dart               entry + theme
  home_screen.dart        map + control rail + sheet, parallax dim
  theme.dart              colors/type sampled from the video frames
  data/flight.dart        AC 115 YYZ→YVR mock data
  map/great_circle.dart   slerp arc + bearing math
  map/flight_map.dart     Mapbox globe, glow route, overlay airport chips
  sheet/my_flights_sheet.dart  draggable sheet, list ⇄ detail states
  sheet/flight_detail.dart     arrival banner, gate pills, delay bars, WMP card
  widgets/bits.dart       roundel, pills, round buttons
```

## Notes / knobs

- **Route glow** = two `LineLayer`s (wide blurred pass under a crisp white core). Tweak in `flight_map.dart`.
- **Airport chips & plane** are real Flutter widgets projected with `pixelForCoordinate`, coalesced to one update per frame. If chips ever land offset on a device, divide by `devicePixelRatio` — older plugin versions returned physical px.
- **Sheet snaps** at 0.16 / 0.44 / 0.94 with haptics; tapping the flight card swaps the sheet content to the detail view and expands.
- **Delay bars** sweep in with a 700ms `TweenAnimationBuilder` — looks great in screen recordings.
- API surface targets `mapbox_maps_flutter` 2.x; if you're on a newer major, check `addSource`/`addLayer` signatures in the changelog.
- No image assets and no UI packages — every visual except the map itself is drawn with core Flutter.
