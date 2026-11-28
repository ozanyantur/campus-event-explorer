# Campus Event Explorer

BIM493 – Mobile Programming I | Assignment #1 | 2026-2027

A Flutter mobile app for discovering campus events, saving favorites and managing your own participation. All data is fictional and stored in Dart code, so the app works fully offline.

## Team

| Full name | Student ID | Contribution |
|---|---|---|
| FULL NAME 1 | STUDENT ID 1 | e.g. data model, Explore screen, search/filter |
| FULL NAME 2 | STUDENT ID 2 | e.g. details screen, image viewer, join/cancel logic, README |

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

## Test checklist

Tick each item only after you have actually tested it on the running app.

- [ ] Full event (Campus Winter Concert) shows "Full" and cannot be joined
- [ ] Event with exactly one place (Hackathon) can be joined once; after that it can still be cancelled
- [ ] Join dialog shows title, date/time and venue; "No" and tapping outside leave the data unchanged
- [ ] Cancel dialog: "No" keeps participation; "Yes" removes the event from My Events and restores one place
- [ ] Joining the same event twice does not create a duplicate or decrease capacity twice
- [ ] Search with different letter case and surrounding spaces finds the same results
- [ ] Search combined with a category filter works; match count is correct
- [ ] Empty-search case shows a readable message; the clear button restores the list
- [ ] Favorites and My Events show empty-state messages when they have no items
- [ ] Favorite toggled on a card/details screen updates all views
- [ ] Double-tap on details image opens the enlarged image; Back works on both screens
- [ ] Custom font is visibly applied

## Known limitations

- Favorites and joined events are kept in memory only and reset when the app restarts (allowed by the assignment).
- ADD ANY OTHER LIMITATION YOU FIND (for example: tested only on Android emulator).