# CineTrack 🎬

A mobile movie discovery and watchlist app built with Flutter, Clean Architecture, Provider, and the TMDB API.

> **Status:** Project scaffold in progress. This README will grow as each module (auth, home, search, details, watchlist, favorites, profile, settings) is built out.

## 1. Prerequisites

- Flutter SDK (stable channel, 3.x) — [install guide](https://docs.flutter.dev/get-started/install)
- A code editor (VS Code or Android Studio)
- A free TMDB account

## 2. Get a TMDB API Key

1. Create an account at https://www.themoviedb.org/signup
2. Go to **Settings → API** → https://www.themoviedb.org/settings/api
3. Request an API key (choose "Developer", fill in the short form — any personal project description works)
4. Copy the **API Key (v3 auth)** value

## 3. Configure the project

```bash
cp .env.example .env
```

Open `.env` and paste your key:

```
TMDB_API_KEY=your_real_key_here
TMDB_BASE_URL=https://api.themoviedb.org/3
TMDB_IMAGE_BASE_URL=https://image.tmdb.org/t/p
```

`.env` is already listed in `.gitignore` — it will never be committed.

## 4. Install dependencies

```bash
flutter pub get
```

## 5. Run the app

```bash
flutter run
```

## 6. Project structure

```
lib/
├── core/            # constants, theme, routes, utils, shared services, shared widgets
├── data/            # datasources, models (DTOs), repository implementations, API services
├── domain/          # entities, repository interfaces, usecases (business logic)
├── presentation/    # screens, providers (state), presentation-only widgets
├── shared/          # cross-cutting models/widgets/extensions/helpers
├── app.dart
└── main.dart
```

## 7. Testing

```bash
flutter test
```

## 8. Build status / roadmap

- [x] Project scaffold, folder structure
- [x] `pubspec.yaml` with all dependencies
- [x] `.env` configuration + `ApiConstants`
- [ ] Theme (Material 3, light/dark)
- [ ] Routing
- [ ] Local auth (splash, onboarding, login, register)
- [ ] Home screen (trending/popular/upcoming/top rated)
- [ ] Search
- [ ] Movie details
- [ ] Watchlist & Favorites
- [ ] Profile & Settings
- [ ] Polish (animations, shimmer, error/empty states)

---

Built as a learning/coursework project.
