# ecocycle_company

A Flutter application for EcoCycle Company using GetX (`binding`, `controller`, `view`) with an initial splash route.

## Folder Structure

```text
ecocycle_company/
├── android/                             # Android platform project
├── linux/                               # Linux desktop platform project
├── macos/                               # macOS desktop platform project
├── web/                                 # Web platform assets & entrypoint
├── windows/                             # Windows desktop platform project
├── lib/
│   ├── main.dart                        # MyApp & GetMaterialApp starting at AppRoutes.splash
│   ├── core/
│   │   ├── app_color/
│   │   │   └── app_colors.dart          # Centralized AppColors palette
│   │   ├── constants/
│   │   │   └── app_constants.dart       # App-wide static constants
│   │   ├── error/
│   │   │   └── failures.dart            # Base Failure hierarchy
│   │   ├── routes/
│   │   │   ├── app_pages.dart           # GetPage definitions & bindings
│   │   │   └── app_routes.dart          # Named route constants (splash, dummySplash, home, addProduct)
│   │   ├── theme/
│   │   │   └── app_theme.dart           # Material 3 theme using AppColors
│   │   ├── usecase/
│   │   │   └── usecase.dart             # Sync & async UseCase contracts
│   │   └── utils/
│   │       └── result.dart              # Sealed Result<T> (Success / Err)
│   └── features/
│       ├── splash/
│       │   ├── binding/splash_binding.dart
│       │   ├── controller/splash_controller.dart
│       │   └── view/splash_view.dart
│       ├── dummy_splash/
│       │   ├── binding/dummy_splash_binding.dart
│       │   ├── controller/dummy_splash_controller.dart
│       │   └── view/dummy_splash_view.dart
│       ├── home/
│       │   ├── binding/home_binding.dart
│       │   ├── controller/home_controller.dart
│       │   └── view/home_view.dart
│       └── add_product/
│           ├── binding/add_product_binding.dart
│           ├── controller/add_product_controller.dart
│           └── view/add_product_view.dart
├── test/
│   ├── features/
│   │   ├── dummy_splash/view/dummy_splash_view_test.dart
│   │   └── splash/controller/splash_controller_test.dart
│   └── widget_test.dart
├── analysis_options.yaml
└── pubspec.yaml
```

## Commands

Run the app:

```sh
flutter run
```

Run static analysis and tests:

```sh
flutter analyze
flutter test
```
