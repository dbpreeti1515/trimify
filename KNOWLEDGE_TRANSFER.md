# Omaid App - Project Knowledge Transfer Document

Welcome to the Omaid App project! This document is designed to help new developers quickly onboard, understand the application's architecture, tools, and technical stack, and start contributing efficiently without needing to ask basic setup questions.

## 1. Project Overview
**Omaid App** (`desa` internally) is a comprehensive Health and Fitness application built with Flutter. It encompasses diverse wellness features including meal and nutrition tracking, water progress tracking, daily step counting, a chatbot experience for meal confirmation, fitness routines, and personal profiling.

## 2. Technology Stack & Core Packages
The project leverages the Flutter framework (Dart) for cross-platform app development. Here is the primary stack used in the project:
*   **State Management:** `get` (GetX) is extensively used for state management and dependency injection across features (e.g., `SignUpController`).
*   **Routing:** `go_router` handles navigation (configured inside `lib/utils/routes/app_pages.dart`).
*   **Networking:** `http` package is used for API requests and backend interaction.
*   **Local Storage & Caching:** 
    *   `hive` & `hive_flutter` for storing fast, local key-value data (e.g., daily steps, baseline steps, and target steps).
    *   `get_storage` for general app preferences.
*   **Payments:** `flutter_stripe` is used to handle payment gateways and transactions.
*   **Notifications:** `firebase_messaging` and `flutter_local_notifications` handle push and internal notifications.
*   **Environment Variables:** `flutter_dotenv` stores keys like STRIPE_PUBLISHABLE_KEY in a local .env file. Since the .env file is added to .gitignore, it is not uploaded to GitHub and will not appear after cloning the project.
    => You can get the required Stripe and Gemini keys from the backend services or project owner and create your own local .env file.

## 3. Project Structure
The source code follows a heavily feature-based and modular architecture inside the `lib/` folder to maintain separation of concerns:

### `lib/features/`
This folder contains the core business logic, categorized by feature module. Each feature contains its own views and controllers (via GetX):
*   `authentication/`: Login, Sign Up.
*   `chatBoat/`: AI Bot chat and meal confirmation integrations.
*   `fitness/`: Exercise and workout routines.
*   `home/`: The main dashboard of the app.
*   `nutrition/`, `water/`, `weight/`, `stepCounter/`: Tracking modules.
*   `profile/`, `progress/`, `introduction/`, `static/`: User-centric features and static pages.

### `lib/utils/`
This directory holds reusable, global configurations and helper tools:
*   **`components/`, `cards/`, `customeBottomSheet/`**: Reusable generic UI components used globally across the app.
*   **`constants/`**: Holds generic layout constants like `app_colors.dart` and `app_sizer.dart`.
*   **`routes/`**: Contains `AppGoRouter` definition and route name enums.
*   **`network/`, `ApiResponseHndler/`**: Handles HTTP configurations, timeouts, and standardizing API responses.
*   **`validators/`, `formatters/`, `loaders/`**: Form validation logic, date/string formatters, and global loading overlays.

### `lib/data/`
Deals with raw data handling, such as local storage setup configurations (`storage_utility.dart`) and notification handling services (`NotificationService.dart`).

### `lib/widgets/`
Core reusable Flutter widgets that are smaller than components, generally stateless pure graphical elements.

## 4. Key Architectural Behaviors
*   **App Initialization (`main.dart`):** The app starts by initializing Firebase, reading environment variables via `dotenv`, configuring Stripe's publishable key, establishing Hive boxes for step tracking, and initiating `AppLocalStorage`.
*   **UI Constraints:** The device orientation is locked to **Portrait Up/Down**.
*   **Global Loader:** Navigation and async interactions are wrapped by `GlobalLoaderOverlay` configured globally in `main.dart`.
*   **Theming:** Centralized `ThemeData` specifying colors, Material 3 usage, and scrollbar configurations.

## 5. Development Setup: Getting Started
For any new developer diving in, ensure you follow these steps:

1.  **Clone the Repository** and open it in your preferred IDE (Android Studio / VS Code).
2.  **Environment Variables:** You MUST have a `.env` file in the root of the project with all necessary keys (such as `STRIPE_PUBLISHABLE_KEY=...`).
3.  **Fetch Dependencies:** Run `flutter pub get`.
4.  **Run the App:** Use `flutter run` on an emulator or physical device.

## 6. Coding Guidelines & Best Practices
*   **Adding new routes:** Ensure all new screens register inside `utils/routes/app_pages.dart` using GoRouter.
*   **Managing State:** Generate a `GetxController` inside its respective feature folder. Do not clutter the presentation layer (`View`) with business logic.
*   **Colors/Sizing:** Don't hardcode colors or sizes. Always use classes like `AppColor` and `AppRes` or `Sizer` configurations inside the `utils/constants/` directory.

---
*Generated for the Omaid App development team to streamline developer onboarding.*
