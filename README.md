# 💊 Nutriflex — Flutter Supplements Store App

A clean, production-ready Flutter supplements browsing app built with **Riverpod**, **GoRouter**, and a polished UI powered by **Lottie**, **Iconsax**, and **Carousel Slider**. Features feature-first architecture, centralized theming, and smooth animated experiences across all platforms.

![Flutter](https://img.shields.io/badge/Flutter-%2302569B.svg?style=for-the-badge&logo=Flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-%230175C2.svg?style=for-the-badge&logo=Dart&logoColor=white)

## 🖼️ Images


![UI](assets/images/app_image.png)


## ✨ Features

| | Feature |
|---|---|
| 💊 | **Supplements Catalogue** — Browse proteins, creatine, vitamins, and more |
| 🎠 | **Carousel Sliders** — Swipeable hero banners for featured and trending products |
| 🗂️ | **Category Filtering** — Filter by Pre-Workout, Post-Workout, Vitamins, and more |
| 🔍 | **Product Detail** — In-depth supplement info with ingredients and usage |
| 🧭 | **GoRouter Navigation** — Declarative, type-safe routing across all screens |
| 🎨 | **Centralized Theme** — All colors, spacing, and typography from one source |
| 🐣 | **Lottie Animations** — Polished loading, success, and empty-state animations |
| 📦 | **Clean Architecture** — Features, Core, and Router clearly separated |
| 🔤 | **Custom Fonts** — Poppins, Raleway, and Unbounded for expressive typography |
| 🏠 | **Cross-Platform** — Android, iOS, Web, Windows, macOS, and Linux |

---

## 🏗️ Architecture

```
lib/
  features/
    home/
      pages/
        home_page.dart              # Main dashboard with featured supplements
      widgets/
        product_card.dart           # Reusable supplement product card
        category_chip.dart          # Filter chip for supplement categories
        featured_banner.dart        # Carousel banner for hero products
      providers/
        home_provider.dart          # Home screen state via Riverpod
    product/
      pages/
        product_detail_page.dart    # Supplement detail — ingredients, usage, info
      providers/
        product_provider.dart       # Product detail state management
    onboarding/
      pages/
        onboarding_page.dart        # Lottie-animated onboarding/splash flow
  core/
    const/
      app_sizes.dart                # Centralized spacing constants
    theme/
      custom_theme.dart             # ThemeData with custom ColorScheme
    widgets/
      custom_carousel.dart          # Reusable carousel slider wrapper
      animated_loader.dart          # Lottie-based loading widget
  routers/
    app_router.dart                 # GoRouter config & route definitions
  main.dart
```

---

## 🔌 State Management

Nutriflex uses **Riverpod** for reactive, testable state management across all features.

```dart
// Feature-scoped providers keep supplement state isolated
final homeProvider = StateNotifierProvider<HomeNotifier, HomeState>((ref) {
  return HomeNotifier();
});

final productProvider = StateNotifierProvider<ProductNotifier, ProductState>((ref) {
  return ProductNotifier();
});
```

Immutable state models with `copyWith` ensure predictable UI updates:

```dart
class HomeState {
  final List<Supplement> featuredProducts;
  final String selectedCategory;
  final bool isLoading;

  HomeState({
    required this.featuredProducts,
    this.selectedCategory = 'All',
    this.isLoading = false,
  });

  HomeState copyWith({
    List<Supplement>? featuredProducts,
    String? selectedCategory,
    bool? isLoading,
  }) {
    return HomeState(
      featuredProducts: featuredProducts ?? this.featuredProducts,
      selectedCategory: selectedCategory ?? this.selectedCategory,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}
```

---

## 🧭 Routing

GoRouter provides declarative, clean navigation throughout the app:

```dart
final appRouter = GoRouter(
  initialLocation: '/home',
  routes: [
    GoRoute(path: '/onboarding', builder: (_, __) => const OnboardingPage()),
    GoRoute(path: '/home',       builder: (_, __) => const HomePage()),
    GoRoute(path: '/product',    builder: (_, __) => const ProductDetailPage()),
  ],
);
```

---

## 🎨 Theme

All visual tokens live in a single `custom_theme.dart`, keeping styling consistent across the entire app:

```dart
final appTheme = ThemeData(
  colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepOrange),
  fontFamily: 'poppins',
  useMaterial3: true,
);
```

---

## 📦 Packages Used

| Package | Version | Purpose |
|---|---|---|
| `flutter_riverpod` | ^3.3.1 | Reactive state management |
| `riverpod` | ^3.2.1 | Core Riverpod library |
| `go_router` | ^17.2.3 | Declarative routing |
| `carousel_slider` | ^5.1.2 | Swipeable product banners |
| `lottie` | ^3.3.3 | JSON-based animations |
| `iconsax` | ^0.0.8 | Polished icon library |
| `gap` | ^3.0.1 | Clean spacing in layouts |

---

## 🔤 Custom Fonts

Three distinct typefaces power the Nutriflex visual identity:

| Font | Use Case |
|---|---|
| **Poppins** | Body text, labels, and UI elements |
| **Raleway** | Section headings and descriptive text |
| **Unbounded** | Bold display text, hero titles, product names |

---

## 🚀 Getting Started

### Prerequisites

- Flutter SDK `>=3.35.0`
- Dart SDK `^3.11.5`

### Installation

```bash
git clone https://github.com/dartrox404/Nutriflex.git
cd Nutriflex
flutter pub get
flutter run
```

### Run on a specific platform

```bash
flutter run -d chrome        # Web
flutter run -d android       # Android
flutter run -d ios           # iOS
flutter run -d windows       # Windows
```

---

## 👨‍💻 Author

**Arslan Javed** — Flutter Developer

📧 arslanjaved57420@gmail.com  
🔗 [LinkedIn](https://linkedin.com)  
🐙 [GitHub](https://github.com/dartrox404)

---

## 📄 License

MIT License — feel free to use, fork, and build upon this project.