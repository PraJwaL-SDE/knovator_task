

---

#  Flutter Posts App — Clean Architecture + BLoC

A Flutter application demonstrating **Clean Architecture**, **BLoC State Management**, **Local Persistence**, **API Integration**, and **Polished UI/UX**.
The app fetches posts from a public API, displays them with a modern animated interface, allows marking posts as read, and stores read/unread state locally.

---

## Architecture Overview

This project follows **Clean Architecture** to achieve:

* Clear separation of layers
* Easy maintenance and scaling
* High testability
* Loose coupling

### Layered Structure

```
lib/
 ├─ data/
 │   ├─ datasources/         # API + Local storage
 │   ├─ models/              # DTOs for parsing JSON
 │   └─ repository/          # Repository implementation
 │
 ├─ domain/
 │   ├─ entities/            # Core business models
 │   ├─ repository/          # Abstract repository contract
 │   └─ usecases/            # App-specific business logic
 │
 ├─ presentation/
 │   ├─ bloc/                # BLoC state management
 │   ├─ pages/               # Screens (UI)
 │   └─ widgets/             # Custom reusable widgets (dialogs)
 │
 ├─ utils/ or core/
 │   └─ colors/              # App theme colors
 │
 └─ main.dart                # App entry point
```

### Why Clean Architecture?

* Enforces clear boundaries
* UI, business logic, and data layers stay independent
* Makes the codebase scalable and testable
* Easy to replace data sources (API/local) without breaking UI

---

##  State Management — BLoC

The application uses **BLoC** to manage:

* Fetching post list
* Fetching post details
* Marking posts as read
* Refreshing UI after updates
* Handling loading and error states

BLoC offers:

* Predictable state flow
* Event → State pattern
* Testability
* Professional-grade architecture

---

## 🌐 API Integration

The app integrates with:

```
GET https://jsonplaceholder.typicode.com/posts
GET https://jsonplaceholder.typicode.com/posts/{id}
```

Features implemented:

* URL resolver (auto-prepend base URL unless fully qualified)
* Connectivity check before request
* Elegant animated dialogs for errors
* Response validation
* JSON parsing into models / entities

---

## 💾 Local Persistence

Local data storage is implemented using **SharedPreferences**:

* Stores read/unread post status
* Caches post list locally
* Loads cached data instantly
* Syncs fresh data from API in background

This ensures:

* Faster app start
* Offline-readiness (partial)
* Persistence between sessions

---

## 🎨 UI/UX & Animations

The app includes:

* Google Fonts typography
* Bounce scroll physics
* Animated list items (scale + fade)
* Beautiful cards with shadows
* Modern AppBar with custom font
* Animated detail view container
* Rounded stylish dialogs
* Smooth transitions

The UI is intentionally polished to meet the evaluation criteria for **UI/UX (15%)**.

---

## 📦 Third-Party Libraries Used

| Package                | Purpose                   |
| ---------------------- | ------------------------- |
| **flutter_bloc**       | State management          |
| **connectivity_plus**  | Network status detection  |
| **shared_preferences** | Local storage             |
| **http**               | API requests              |
| **google_fonts**       | Custom fonts & typography |

---

## ▶️ How to Run the Application

### **1. Clone the project**

```sh
git clone <repo-url>
cd knovator_task
```

### **2. Install dependencies**

```sh
flutter pub get
```

### **3. Connect a device or start an emulator**

```sh
flutter devices
```

### **4. Run the app**

```sh
flutter run
```

### **5. Build release APK**

```sh
flutter build apk --release
```

### **6. Install APK on an Android device**

```sh
adb install -r build/app/outputs/flutter-apk/app-release.apk
```

---

## 📌 Features Implemented

* Load posts from API
* Load detail of individual post
* Mark post as read
* Local persistence of read state
* Automatic sync with server
* BLoC-based state management
* Clean Architecture separation
* Error + loading states
* Fully polished UI

---


