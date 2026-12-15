# Voltix

Interactive engineering-mathematics laboratory built with Flutter.

> **Explore. Simulate. Engineer.**

Voltix is a course project for **Applied Topics in Engineering Mathematics**.
It turns special functions and probability models into small, interactive tools.

## Features

| Tool | Question | Mathematics |
|---|---|---|
| **Math Lab** | Evaluate Γ(x) and B(m, n), and see their curves | Gamma and Beta functions |
| **Reality Check** | Which of two products is really better? | Beta–Bernoulli Bayesian model, Monte Carlo comparison |
| **Deadline Check** | Will a task finish before its deadline? | Gamma distribution, CDF and quantiles |

The interface is mobile-first, dark-themed and built around a shared cyan/lime
accent system.

## Documentation

Read the graduation project documentation:
**[docs/Voltix-Graduation-Project-Documentation.pdf](docs/Voltix-Graduation-Project-Documentation.pdf)** —
typeset PDF covering the mathematics, numerical methods, architecture and
validation.

Editable Word version:
**[docs/Voltix-Graduation-Project-Documentation.docx](docs/Voltix-Graduation-Project-Documentation.docx)** —
native Word equations, styles and linked contents.

Markdown source:
**[docs/voltix-documentation.md](docs/voltix-documentation.md)**.
Documentation index: **[docs/README.md](docs/README.md)**.

## Run

```bash
flutter pub get
flutter run
```

## Verify

```bash
flutter analyze
flutter test
```

Tests cover the Gamma CDF against its closed form, quantile inversion, the
Deadline Check state, and a widget smoke test of the Deadline Check screen.

## Structure

```text
lib/
├── app/          routing, theming
├── core/         extensions, DI, responsive helpers, shared widgets
└── features/
    ├── deadline_check/
    ├── failure/
    ├── home/
    ├── math_lab/
    ├── reality_check/
    └── splash/
```

## Stack

Flutter · Dart · `flutter_bloc` / Cubit · `get_it` · `flutter_math_fork` ·
custom `CustomPainter` charts.

## Icons

The launcher icon is generated from `assets/images/launcher.png` for Android,
iOS, macOS, Windows and web:

```bash
dart run flutter_launcher_icons
```

Configuration lives in the `flutter_launcher_icons` section of `pubspec.yaml`.

