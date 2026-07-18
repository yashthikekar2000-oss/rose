# Rose

A dating app UI built with Flutter. State management is Bloc, structured with
clean architecture. The Home feed pulls live data from the randomuser.me API;
the rest of the screens are UI with local data and working navigation.

## Features

- Swipeable card deck — drag to follow the finger, rotation, LIKE/NOPE stamps,
  fly-out / spring-back, and undo.
- The full profile detail lives in the same scroll, right below the card.
- Home states: shimmer while loading, an error view with retry, an empty state,
  and pull-to-refresh.
- Compliment bottom sheet → ideas picker → send → chat.
- Chat detail, messages list, notifications, date now, plus two placeholder tabs.
- Custom bottom navigation that keeps each tab's state (IndexedStack).

## Architecture

Split by feature, presentation → domain → data:

```
lib/
  core/        theme, constants, DI (get_it), network (Dio)
  features/
    home/      data / domain / presentation (Bloc)
    compliments, chat, notifications, date_now, admirers, events, app_shell
  shared/widgets/   reusable widgets (chips, tiles, buttons, swipe stack, …)
```

Home uses a Bloc:

- Events: `FetchUsers`, `RefreshUsers`, `SwipeLeft`, `SwipeRight`, `UndoSwipe`
- States: `HomeInitial`, `HomeLoading`, `HomeLoaded(users, deckIndex)`, `HomeError`

Everything is wired in `core/di/injector.dart` with get_it:
`ApiClient → remote data source → repository → GetUsers use case → HomeBloc`.
Errors are mapped to a typed `ApiException` (no internet / timeout / server /
parse) and the JSON model parses defensively (e.g. `postcode` can be an int or a
string).

## API

```
GET https://randomuser.me/api/?results=20
```

Name, age, gender, city, state and DOB come straight from the response. A handful
of display values (distance, match %, reply time, profession, height) are derived
from a hash of the user id so they stay the same across rebuilds instead of
flickering with `Random()`.

A note on photos: randomuser's `picture.large` is only 128px, which looks soft
stretched across a full card, so the card shows a bundled HD portrait matched to
the user's gender. The API photo is still used for the smaller avatars in
chat / messages / notifications. On web the images go through a small CORS proxy
because the randomuser image CDN doesn't send CORS headers; on mobile they load
directly with `cached_network_image`.

## Running

```bash
flutter pub get
flutter run                                    # device / emulator
flutter run -d chrome                          # web
flutter build apk --release                    # universal APK
flutter build apk --release --split-per-abi    # smaller per-ABI APKs (~21–25MB)
```

The launcher icon is generated with flutter_launcher_icons — `dart run
flutter_launcher_icons` after changing the art in `assets/icon/`.

## Tests

```bash
flutter analyze
flutter test
```

The tests cover the JSON model, the Home bloc (fetch / swipe / undo / deck
exhaustion / refresh), widget overflow on small screens and at a larger text
scale, and a boot + navigation smoke test.

## Packages

flutter_bloc, equatable, dio, get_it, cached_network_image, shimmer,
google_fonts, intl.

## Note on icons

The `lucide_icons` package doesn't compile on newer Flutter (it extends
`IconData`, which is now `final`), so the same Lucide font is bundled and a small
`LucideIcons` shim in `core/icons/` exposes the glyphs. Same API, same look.
