# 📱 InterviewTask — Flutter BLoC Authentication App

A Flutter application implementing **user authentication (Sign Up / Sign In)** using modern Flutter libraries and clean architecture practices.  
It demonstrates structured state management with **BLoC**, secure API communication using **Dio**, and comprehensive testing support.

---

## 🚀 Overview

The app provides a complete login and signup flow powered by **BLoC (Business Logic Component)** for predictable state handling.  
It communicates with a remote REST API using **Dio**, validates user input, and manages authentication states efficiently.  
All components are designed with scalability, readability, and testability in mind.

---

## 🧩 Project Architecture

lib/
├── core/
│ ├── constants/ # API URLs and keys
│ ├── network/ # Dio client configuration & error handling
│ └── utils/ # Common helpers (validators, extensions)
│
├── data/
│ ├── models/ # Data classes (e.g. UserModel)
│ └── repositories/ # Handles API calls (AuthRepository)
│
├── logic/
│ └── bloc/
│ └── auth_bloc/ # AuthBloc, AuthEvent, AuthState
│
├── presentation/
│ ├── screens/ # Login and Signup screens
│ ├── widgets/ # Reusable UI components
│ └── themes/ # Colors, typography, app theme
│
└── main.dart # Application entry point

test/
├── bloc/ # Tests for AuthBloc
├── repositories/ # Tests for AuthRepository
└── utils/ # Tests for Validators




### ✅ Why this structure?
- **Separation of layers** — UI, business logic, and data are independent.
- **Maintainability** — Adding new modules (e.g., Profile, Dashboard) is simple.
- **Testability** — Each layer is mockable and independently testable.

---

## ⚙️ Dependencies Explained

| Package | Purpose |
|----------|----------|
| **flutter_bloc** | Manages the state of the application using the BLoC pattern. |
| **equatable** | Allows clean comparison of BLoC states and events. |
| **dio** | Handles API requests with powerful error handling and interceptors. |
| **cupertino_icons** | Provides iOS-style icons for cross-platform UI consistency. |
| **flutter_test** | Official Flutter testing framework for unit and widget tests. |
| **bloc_test** | Simplifies testing of BLoC state transitions. |
| **mocktail** | Creates mock classes for repositories or services during testing. |
| **flutter_lints** | Enforces recommended lint rules for clean and safe Dart code. |

---

## 🔐 Authentication Flow

1. **User submits credentials** → `AuthBloc` receives a `SignInRequested` or `SignUpRequested` event.
2. **AuthBloc** calls the `AuthRepository` → which makes a POST request using Dio.
3. **AuthRepository** returns a `UserModel` (or throws an `ApiException`).
4. **AuthBloc** updates the state →
    - `AuthLoading` during request
    - `AuthSuccess` on success
    - `AuthFailure` on error
5. **UI reacts automatically** through `BlocConsumer` to show progress indicators or messages.

---

## 🌐 API Configuration

| Endpoint | Method | Description |
|-----------|--------|-------------|
| `/api/v1/account/signup` | POST | Creates a new user account |
| `/api/v1/account/signin` | POST | Logs in an existing user |

**Base URL:** `http://demo.marinecareerlink.com`  
**Header Required:**  

AuthKey: "test"

---

## 🧠 Validators

Common validation logic is implemented inside `Validators` class:

| Field | Validation |
|--------|-------------|
| Email | Checks for valid email pattern |
| Password | Minimum 6 characters |
| Name | Must not be empty |
| Phone | Ensures valid 10-digit format |

Unit tests ensure each validator behaves as expected.

---

## 🧪 Running Tests

To execute all unit tests:
```bash
flutter test



Setup and Run

Make sure Flutter (stable channel) is installed.

From the project root:

flutter pub get
flutter run


The app will launch on the connected device or emulator.
