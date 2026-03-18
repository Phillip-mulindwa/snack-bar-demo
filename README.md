# Snackbar Demo — Flutter Shopping Cart Notification

A Flutter app built to explore how **SnackBars** work in a real, tangible UI context. Rather than a counter button or a generic "hello world", this is something that actually *makes sense* — a mini shop product card that fires a success notification when you tap **Add to Cart**.

It's a small project, but it covers a handful of things that come up constantly in real Flutter development: StatefulWidget lifecycle, ScaffoldMessenger, custom SnackBar styling, and clean widget decomposition.

---

## What it does

You land on a simple shop screen showing a product — *Wireless Headphones, $120*. Tap the orange **Add to Cart** button and a green floating SnackBar slides up from the bottom with a check icon and a success message. Clean, focused, and easy to follow.

![App Screenshot](screenshot.png)

> If the screenshot above doesn't load, run the app yourself — it looks much better live.

---

## Tech stack

- **Flutter** (stable channel)
- **Dart** 
- Material Design widgets
- No external state management — just `setState` and `ScaffoldMessenger`

---

## Getting started

### Prerequisites

Make sure you have Flutter installed and set up on your machine. If not, follow the [official install guide](https://docs.flutter.dev/get-started/install).

Check everything is good:


flutter doctor


### Clone and run

```bash
# Clone the repo
git clone 
cd snackbar_demo

# Install dependencies
flutter pub get

# Run on your preferred platform
flutter run
```

### Target a specific platform

```bash
# Android
flutter run -d android

# iOS (macOS only)
flutter run -d ios

# Chrome (web)
flutter run -d chrome

# Windows
flutter run -d windows
```

### Run tests

```bash
flutter test
```

### Analyse code quality

```bash
flutter analyze
```

---

#
```

The whole demo lives in those two files. `home_screen.dart` is where the interesting stuff happens — the SnackBar is triggered inside a button `onPressed` callback using `ScaffoldMessenger.of(context).showSnackBar(...)`.

---

## Key Flutter concepts demonstrated

| Concept | Where |
|---|---|
| `StatefulWidget` | `HomeScreen` in `home_screen.dart` |
| `ScaffoldMessenger` + `SnackBar` | `_addToCart()` method |
| Floating SnackBar with custom styling | `SnackBarBehavior.floating`, `backgroundColor`, `shape` |
| Card and layout composition | `Card`, `Column`, `Icon`, `ElevatedButton` |

---

## Attribution

- Built with [Flutter](https://flutter.dev) — Google's open-source UI toolkit
- Icons via [`cupertino_icons`](https://pub.dev/packages/cupertino_icons) `^1.0.8`
- Linting via [`flutter_lints`](https://pub.dev/packages/flutter_lints) `^6.0.0`
- Design follows standard Material Design shopping UI patterns

---

## Why this exists

SnackBars are one of those things that look trivial in the docs but have a few gotchas in practice — especially around `ScaffoldMessenger` context scoping and floating vs. fixed behaviour. This demo is a clean reference point for getting them right quickly in future projects.

