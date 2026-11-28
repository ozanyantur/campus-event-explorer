# Campus Event Explorer

BIM493 – Mobile Programming I | Assignment #1 | 2026-2027

A Flutter mobile app for discovering campus events, saving favorites and managing your own participation. All data is fictional and stored in Dart code, so the app works fully offline.


## Flutter version

Required: Flutter 3.47.6 (Stable channel).

Output of `flutter --version` on the machine used for this project:

```
PASTE THE REAL OUTPUT HERE
```

## Setup and run

```bash
flutter --version      # must show 3.47.6 on the stable channel
flutter pub get
flutter run            # with an emulator or a device connected
```

## Features

- Explore: scrollable event cards (image, title, category, date/time, venue, availability label, favorite button)
- Title search (ignores letter case and surrounding spaces) combined with category filter (All, Technology, Arts, Sports), live match count, empty-state message and a clear-search button
- The same search/filter settings apply to Explore, Favorites and My Events
- Details screen with all event information, favorite button and join/cancel button
- Double-tap on the details image opens an enlarged image screen; normal Back navigation on both screens
- Join and cancel participation with confirmation dialogs; capacity updates; full events cannot be joined; total joined count
- Favorites and My Events views that stay consistent with the rest of the app during the session
- Bundled local images and a bundled custom font (Tuffy)

## Project structure

```
lib/
  main.dart            # UPDATE this section if you split the code into more files
assets/
  images/              # tech.jpg, arts.jpg, sports.jpg
  fonts/               # Tuffy-Regular.ttf (+ license/readme)
pubspec.yaml
pubspec.lock
```

## Asset credits and licenses

| Asset | Author / source | License |
|---|---|---|
| assets/images/tech.jpg | AUTHOR + URL | LICENSE |
| assets/images/arts.jpg | AUTHOR + URL | LICENSE |
| assets/images/sports.jpg | AUTHOR + URL | LICENSE |
| assets/fonts/Tuffy-Regular.ttf | Tuffy by Thatcher Ulrich, SOURCE URL | CONFIRM LICENSE FROM THE DOWNLOAD PAGE; copy its license text into assets/fonts/ if required |

## Screenshots

| Explore | Details |
|---|---|
| ![Explore](docs/screenshots/explore.png) | ![Details](docs/screenshots/details.png) |

| Favorites | My Events |
|---|---|
| ![Favorites](docs/screenshots/favorites.png) | ![My Events](docs/screenshots/my_events.png) |


## Known limitations

- Favorites and joined events are kept in memory only and reset when the app restarts (allowed by the assignment).
- ADD ANY OTHER LIMITATION YOU FIND (for example: tested only on Android emulator).
