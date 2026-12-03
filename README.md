# Bork

Bork is a Flutter app for dog owners. This document describes the current
application structure and its technical boundaries.

## Architecture

Application code lives under `lib/` and is organized by responsibility:

| Directory | Responsibility |
| --- | --- |
| `pages/` | Screens and user-facing flows |
| `widgets/` | Reusable presentation components |
| `theme/` | Theme configuration, colors, and app content |
| `models/` | Typed owner, dog, and signup-draft data |
| `repositories/` | Data-access layer between application logic and data sources |
| `services/` | Supporting infrastructure, such as local draft storage |
| `state/` | Change-notifier state for authentication and signup; `SignupState` manages information throughout registration |
| `utils/` | Shared helpers such as form validators |

### Repository layer

The Dart interfaces in `lib/repositories/` define the application's data-access
boundary:

- `AuthRepository` defines sign-up, sign-in, sign-out, and current-user access.
- `ProfileRepository` defines owner-profile operations.
- `DogRepository` defines dog-profile operations.
- `SignupRepository` defines the operation for completing profile setup.

Pages and state should use repositories rather than access a backend directly.
Repository implementations are not yet connected to a backend; the interfaces
describe the operations for a future data-source implementation.

### Data

`lib/models/` contains the data types used by the repositories. `DogProfile`
and `OwnerProfile` map to the `public.dogs` and `public.profiles` Supabase
schemas defined in `supabase/migrations/`. `SignupDraft` represents signup data
collected during the signup flow. It is a temporary model that holds the
collected information before it is submitted to Supabase. `StorageService` uses
`shared_preferences` to save the draft locally while signup is in progress.

## Shared button specifications (proposed)

Use these shared standards for buttons across the app:

| Property | Proposed standard |
| --- | --- |
| Border radius | 18 |
| Minimum height | 56 |
| Maximum width for form actions | 432 |
| Font size | 17 |
| Font weight | `FontWeight.w600` |
| Horizontal padding | 16 |
| Vertical padding | 12 |
| Colours | Inherited from the light or dark theme |

Prefer Flutter component themes over page-specific button styles. The intended
component mapping is:

| Flutter component theme | Purpose |
| --- | --- |
| `ElevatedButtonTheme` | Primary actions |
| `OutlinedButtonTheme` | Secondary actions |
| `TextButtonTheme` | Less prominent actions, such as Skip or Forgot Password |
| `IconButtonTheme` | Icon-based actions, such as Back |

Pages should specify button behavior and content, while shared themes provide
the visual style. For example:

```dart
ElevatedButton(
  onPressed: _savePupName,
  child: const Text(continueButtonText),
)
```

## Platforms

Flutter platform projects are in `android/`, `ios/`, `linux/`, `macos/`,
`web/`, and `windows/`.

## Development

Install Flutter dependencies and run the app with:

```sh
flutter pub get
flutter run
```

Check Dart code with:

```sh
flutter analyze
```
