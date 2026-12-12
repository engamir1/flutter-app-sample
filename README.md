# flutter-app-sample

A small Flutter app with two screens: a product list with search and category
filters, and a detail screen for the selected product. All data is local, so
the app runs with no backend, no API key and no internet connection.

| List | Detail | Search |
| --- | --- | --- |
| ![List screen](screenshots/01-list.png) | ![Detail screen](screenshots/02-detail.png) | ![Search](screenshots/03-search.png) |

The screenshots above were captured from the running app: the web build served
locally and photographed in a 390×844 phone viewport.

## What it does

- **List screen** shows eight products with a coloured thumbnail, summary,
  price and rating. A search field filters by name or summary, and a row of
  chips filters by category.
- **Detail screen** shows the large image block, price, stock state, rating,
  the full description, and an "Add to cart" button that shows a snack bar.
  Out-of-stock products disable the button.
- The back arrow returns to the list with the search text still in place.

## Requirements

- Flutter 3.47 or newer (this project was built and tested with **Flutter
  3.50.3**, Dart 3.14.3)
- Chrome, or an Android/iOS device or emulator, to run the app

Since Flutter 3.47 the Material widgets ship in the `material_ui` package, so
the imports read `package:material_ui/material_ui.dart`. On an older SDK,
change those imports back to `package:flutter/material.dart` and drop the
`material_ui` line from `pubspec.yaml`.

## Run it

```bash
flutter pub get
flutter run -d chrome          # or: flutter run -d <device-id>
```

Build a release bundle for the web:

```bash
flutter build web --release    # output in build/web
```

## Tests and static analysis

```bash
flutter analyze     # No issues found!
flutter test        # 03: +3: All tests passed!
```

The three widget tests check that the list renders, that the search field
narrows the list, and that tapping a product opens the detail screen.

## Project layout

```
lib/main.dart                         app entry point and theme
lib/models/product.dart               the Product model and price formatting
lib/data/sample_products.dart         the eight sample products
lib/screens/home_screen.dart          list, search field and category chips
lib/screens/product_detail_screen.dart detail screen
test/widget_test.dart                 widget tests
screenshots/                          screenshots taken from the running app
```

## Notes

- No client data, credentials or API keys: the product list is hard-coded in
  `lib/data/sample_products.dart`, which is the first thing to replace with a
  real data source.
- The app is intentionally small. It shows the structure a real project starts
  from: a model, a data source, separate screen widgets and widget tests.
