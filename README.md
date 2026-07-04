# JusticApp

A Flutter app for browsing and searching Brazilian **Súmulas Vinculantes** —
the binding precedents issued by the Supremo Tribunal Federal (STF).

## Features

- Browse binding precedents loaded from a bundled JSON asset.
- Full-text search across precedent number, description, and tags.
- Offline-first: no network or backend required.

## Requirements

- Flutter 3.41.9 or newer
- Dart 3.11.5 or newer

## Getting started

```bash
flutter pub get
flutter test        # run unit and widget tests
flutter run         # run on a connected device, emulator, or simulator
```

## Project layout

| Path | Responsibility |
| --- | --- |
| `lib/models/` | The `Docket` data model and JSON parsing. |
| `lib/repositories/` | `DocketRepository` loads dockets from the asset bundle. |
| `lib/screens/` | The home screen (`SideMenuHomeScreen`). |
| `lib/widgets/` | UI: docket cards, header/search box, drawer, search delegate. |
| `assets/sumulas.json` | The precedent dataset. |

## Data

Precedent data lives in `assets/sumulas.json` as a JSON array of objects with
`sv` (the precedent number), `description`, and `tags`. Replace or extend this
file to update the catalog. The dataset currently ships with the first ten
Súmulas Vinculantes and can be expanded.
