# Doctor Hunt 

**Doctor Hunt** is a full-featured medical appointment booking mobile application built with **Flutter** and **Dart**. Designed with a **Feature-First Clean Architecture** and powered by **BLoC** state management, the application offers a smooth, reliable, and offline-first user experience for searching doctors and scheduling medical appointments.

---

## Features

* **User & Doctor Management:** Secure authentication and role management powered by Firebase Auth and Cloud Firestore.
* **Appointment Scheduling:** Seamless booking and real-time asynchronous data synchronization.
* **Offline-First Caching:** Persistent local storage using `SharedPreferences` to ensure key features and cached doctor data remain available without network latency.
* **Efficient List Pagination:** Optimized rendering and pagination for large datasets of doctors and appointments to maintain high UI performance without unnecessary API/network overhead.
* **Robust Automated Testing:** Comprehensive Unit and Widget test coverage validating state transitions, UI components, and core business logic.

---

## Architecture & Tech Stack

This project strictly adheres to **Feature-First Clean Architecture** principles to keep the codebase modular, testable, and scalable.

```
lib/
├── app/                  # Application-wide settings, themes, and global routes
├── core/                 # Shared utilities, services, network layer, custom widgets, and storage
└── features/             # Feature modules (Auth, Doctor, Appointment, etc.)
    ├── data/             # Data sources, API calls, shared preferences caching, and models
    ├── domain/           # Business logic, use cases, and repository interfaces
    └── presentation/     # UI screens, widgets, and BLoC / Cubit state management
```

### **Tech Stack**
* **Mobile Framework:** [Flutter](https://flutter.dev/) (Dart)
* **State Management:** BLoC / Cubit
* **Backend Services:** Firebase (Authentication, Cloud Firestore)
* **Local Caching:** `SharedPreferences`
* **Architecture:** Feature-First Clean Architecture

---

## 🧪 Testing & Quality Assurance

Quality assurance is a core part of the project design. The test suite covers:

* **Unit Testing:** 
  * Validates business logic, state transitions within BLoCs/Cubits, repositories, and data formatting.
  * Ensures reliability of domain logic independent of UI components.
* **Widget Testing:**
  * Tests individual UI widgets, user interaction flows, form input validation, and screen rendering across different state changes.

### Running the Tests

To execute the full test suite (Unit & Widget tests):

```bash
flutter test
```

To run a specific test file:

```bash
flutter test test/features/doctor/presentation/doctor_screen_test.dart
```

---

## 🛠️ Getting Started

### Prerequisites

* [Flutter SDK](https://docs.flutter.dev/get-started/install) (latest stable version)
* [Dart SDK](https://dart.dev/get-dart)
* Android Studio or Visual Studio Code
* A configured Firebase Project (`google-services.json` / `GoogleService-Info.plist`)

### Installation & Setup

1. **Clone the repository:**
   ```bash
   git clone https://github.com/ayanegm/Doctor_Hunt.git
   cd Doctor_Hunt
   ```

2. **Install dependencies:**
   ```bash
   flutter pub get
   ```

3. **Configure Firebase:**
   * Place `google-services.json` under `android/app/`
   * Place `GoogleService-Info.plist` under `ios/Runner/`

4. **Run the App:**
   ```bash
   flutter run
   ```

---

## 👤 Author

**Aya Shawky**
* **GitHub:** [@ayanegm](https://github.com/ayanegm)
* **Email:** ayanegm016@gmail.com

---

## 📄 License

This project is open-source and available under the [MIT License](LICENSE).
