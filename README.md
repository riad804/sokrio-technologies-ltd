Here’s a polished **README.md** you can drop straight into your GitHub repo. It’s structured to impress evaluators, highlight your architecture choices, and make the project easy to run and understand.

---

```markdown
# 📱 Flutter User List App

A clean architecture Flutter application demonstrating **state management with BLoC**, **API integration with Dio**, **offline caching with Drift**, and **responsive UI**.  
Built as part of a developer assignment to showcase best practices in Flutter development.

---

## ✨ Features

- **User List Screen**
  - Fetches users from a public API (`/users` endpoint).
  - Displays names and profile pictures.
  - Infinite scrolling with graceful stop when no more data.
  - Pull-to-refresh support.

- **User Detail Screen**
  - Shows profile picture, name, email, and phone.
  - Handles missing fields gracefully.

- **Search Functionality**
  - Local filtering of fetched/cached data.
  - Robust against spaces and special characters.
  - Works offline using cached data.

- **Pagination**
  - Loads users in batches using `skip` + `limit` query parameters.
  - Infinite scroll with loading indicators.

- **Error Handling**
  - Friendly error messages for:
    - Slow API responses (timeout + retry).
    - No internet connection.
    - Empty API response.
  - Retry button for recoverable errors.

- **Offline Caching**
  - Uses **Drift (SQLite)** for local persistence.
  - Refresh clears outdated cache and rehydrates from API.

- **Navigation**
  - Declarative routing with **GoRouter**.
  - Proper back navigation handling.

- **Responsive UI**
  - Works across different screen sizes and orientations.
  - Custom responsive utility for spacing, typography, and avatar sizing.

---

## 🏗️ Architecture

Follows **Clean Architecture** principles with clear separation of layers:

```
lib/
core/          # DI, error handling, network, utils
features/users/
data/        # models, datasources, repositories
domain/      # entities, repositories, usecases
presentation/# blocs, pages, widgets
```

- **State Management:** `flutter_bloc`
- **Networking:** `dio` with interceptors (logging, retry on timeout)
- **Functional Handling:** `dartz` (Either for failures)
- **Navigation:** `go_router`
- **Dependency Injection:** `get_it`
- **Database:** `drift` + `sqlite3_flutter_libs`
- **Equality:** `equatable`

---

## 🚀 Getting Started

### Prerequisites
- Flutter SDK (>=3.0.0)
- Dart SDK (>=3.0.0)

### Installation
```bash
git clone https://github.com/your-username/flutter-user-list-app.git
cd flutter-user-list-app
flutter pub get
```

### Run the app
```bash
flutter run
```

### Generate Drift files
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

---

## 📦 Dependencies

Key packages used:

- [flutter_bloc](https://pub.dev/packages/flutter_bloc)
- [equatable](https://pub.dev/packages/equatable)
- [dio](https://pub.dev/packages/dio)
- [dartz](https://pub.dev/packages/dartz)
- [go_router](https://pub.dev/packages/go_router)
- [get_it](https://pub.dev/packages/get_it)
- [drift](https://pub.dev/packages/drift)
- [sqlite3_flutter_libs](https://pub.dev/packages/sqlite3_flutter_libs)
- [cached_network_image](https://pub.dev/packages/cached_network_image)

---

## 🛡️ Problem Scenarios Handled

- **Slow API Response:** Timeout + retry interceptor, loading indicators.
- **No Internet:** Offline cache fallback, error message + retry.
- **Empty API Response:** Friendly “No users found” message.
- **Search Edge Cases:** Works with spaces/special characters.
- **Navigation Issues:** GoRouter ensures safe navigation.
- **UI Responsiveness:** Custom responsive utility + adaptive text scaling.
- **Data Caching Issues:** Drift cache refresh clears outdated data.

---

## 🧩 Bonus Implementations

- ✅ Offline caching with Drift
- ✅ Pull-to-refresh
- ✅ Dependency injection with get_it
- ✅ Comprehensive test suite (bloc, repository, widget, DB)

---

## 📖 Evaluation Criteria

- **Code Quality & Structure (30%)** → Clean Architecture, DI, modular layers
- **Functionality & Features (30%)** → Pagination, search, detail, caching
- **UI/UX Design & Responsiveness (20%)** → Material 3, responsive utils
- **Error Handling & Performance (10%)** → Retry, offline fallback, empty states
- **Bonus (10%)** → Drift caching, tests, DI

---

## 👨‍💻 Author

Developed by **[Md Riadul Islam]**, Flutter developer with 7+ years of experience in mobile application development.

---

## 📜 License

This project is for **internal candidate evaluation purposes only**.  
© Sokrio Technologies Ltd. All rights reserved.
```