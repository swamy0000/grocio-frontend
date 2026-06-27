# Grocio - Flutter Grocery Delivery Application

A production-grade Flutter application for grocery delivery built with a scalable, feature-first architecture.

## Project Overview

This project follows clean architecture principles with a feature-first approach, ensuring code reusability, maintainability, and scalability.

## Project Structure

```
lib/
├── app/                          # Application bootstrap & routing
│   ├── app.dart                  # Main app widget
│   ├── router.dart               # Go Router configuration
│   └── app_initializer.dart      # Dependency initialization
│
├── core/                         # Core functionality & design system
│   ├── api/                      # API configuration
│   │   └── api_endpoints.dart    # Endpoint definitions
│   ├── config/                   # App configuration
│   ├── constants/
│   │   └── app_constants.dart    # Global constants
│   ├── enums/
│   │   └── app_enums.dart        # App-wide enums
│   ├── error/                    # Error handling
│   │   ├── failure.dart          # Failure models
│   │   └── exceptions.dart       # Custom exceptions
│   ├── network/                  # Network layer
│   │   ├── api_client.dart       # HTTP client
│   │   ├── api_interceptor.dart  # Request/response interceptors
│   │   └── dio_provider.dart     # Dio singleton
│   ├── services/                 # Core services
│   ├── storage/                  # Local storage
│   │   ├── secure_storage_service.dart    # JWT & sensitive data
│   │   └── shared_preferences_service.dart # App preferences
│   ├── theme/                    # Design system
│   │   ├── app_colors.dart       # Color palette
│   │   ├── app_radius.dart       # Border radius constants
│   │   ├── app_spacing.dart      # Spacing constants
│   │   ├── app_text_styles.dart  # Typography
│   │   └── app_theme.dart        # Main theme
│   ├── utils/                    # Utility functions
│   │   ├── extensions.dart       # Dart extensions
│   │   ├── string_util.dart      # String utilities
│   │   └── validation_util.dart  # Validation helpers
│   └── widgets/                  # Reusable core widgets
│       ├── custom_text_field.dart
│       ├── empty_state.dart
│       ├── error_state.dart
│       ├── loading_widget.dart
│       └── primary_button.dart
│
├── features/                     # Feature modules (feature-first)
│   ├── auth/                     # Authentication
│   ├── home/                     # Home screen
│   ├── categories/               # Product categories
│   ├── products/                 # Product listing & details
│   ├── cart/                     # Shopping cart
│   ├── address/                  # Address management
│   ├── checkout/                 # Checkout flow
│   ├── payment/                  # Payment processing
│   ├── orders/                   # Order management
│   ├── profile/                  # User profile
│   └── search/                   # Product search
│
├── shared/                       # Shared across features
│   ├── models/
│   │   └── base_model.dart       # Base model classes
│   ├── widgets/                  # Shared widgets
│   └── helpers/
│       └── common_helpers.dart   # Common helpers
│
└── main.dart                     # Entry point
```

## Core Layers

### 1. **App Layer** (`lib/app/`)

- **Purpose**: Application bootstrap and routing
- **Responsibility**: Initialize app, configure routes, setup providers
- **No business logic**: Only infrastructure setup

### 2. **Core Layer** (`lib/core/`)

- **Theme System**: Global design system with colors, spacing, typography, radius
- **Network**: API client with interceptors and error handling
- **Storage**: Secure storage for tokens and app preferences
- **Error Handling**: Custom exceptions and failure models
- **Utils**: Validation, string utilities, and extensions
- **Widgets**: Reusable UI components

### 3. **Features Layer** (`lib/features/`)

- **Feature-first architecture**: Each feature is self-contained
- **Structure**: Each feature can contain screens, models, repositories, providers, etc.
- **Independence**: Minimal coupling between features

### 4. **Shared Layer** (`lib/shared/`)

- **Reusable Models**: Base model classes
- **Shared Widgets**: Components used across features
- **Helpers**: Utility helpers used across the app

## Design System

### Colors

- **Primary**: Green (#22C55E)
- **Background**: White (#FFFFFF)
- **Text**: Near Black (#2A2A2A)
- **Borders**: Soft Gray (#E5E7EB)
- **Semantic**: Success, Error, Warning, Info

### Typography

- **Family**: Plus Jakarta Sans
- **Styles**: Display, Headline, Title, Body, Caption, Button, Label

### Spacing

- **Constants**: xs(4), sm(8), md(12), lg(16), xl(20), xxl(24), xxxl(32), huge(40), mega(48)

### Radius

- **Constants**: small(4), medium(8), large(12), extraLarge(16), circle(999)

## Dependencies

### UI & Navigation

- `go_router: ^14.0.0` - Declarative routing
- `provider: ^6.1.0` - State management
- `cupertino_icons: ^1.0.8` - iOS icons

### Networking

- `dio: ^5.4.0` - HTTP client

### Storage

- `flutter_secure_storage: ^9.0.0` - Secure token storage
- `shared_preferences: ^2.2.2` - App preferences

### Image & Media

- `cached_network_image: ^3.3.0` - Image caching
- `flutter_svg: ^2.0.7` - SVG support

### Typography

- `google_fonts: ^6.1.0` - Google Fonts integration

### Utilities

- `intl: ^0.19.0` - Internationalization
- `connectivity_plus: ^5.0.1` - Network connectivity
- `logger: ^2.2.0` - Logging

### Animation & Loading

- `shimmer: ^3.0.0` - Loading animations
- `lottie: ^2.7.0` - Lottie animations
- `flutter_animate: ^4.2.0` - Animation helpers

## Architecture Principles

### 1. **SOLID Principles**

- Single Responsibility: Each class has one reason to change
- Open/Closed: Open for extension, closed for modification
- Liskov Substitution: Subtypes must be substitutable
- Interface Segregation: Many specific interfaces
- Dependency Inversion: Depend on abstractions

### 2. **Feature-First Architecture**

- Features are independently developed and tested
- Minimal coupling between features
- Shared code goes to `core/` and `shared/`

### 3. **Clean Code**

- Meaningful naming conventions
- No code duplication
- Proper error handling
- Const constructors wherever possible

### 4. **State Management**

- Provider for dependency injection and state management
- Separation of concerns between business logic and UI

### 5. **Error Handling**

- Custom exceptions for specific error types
- Failure models for result types
- Proper error logging and user feedback

## Getting Started

### Prerequisites

- Flutter 3.12.0 or higher
- Dart 3.12.0 or higher

### Installation

```bash
# Install dependencies
flutter pub get

# Generate necessary files (if any)
flutter pub run build_runner build

# Run the application
flutter run
```

### Build for Production

```bash
# Android
flutter build apk --release

# iOS
flutter build ios --release

# Web
flutter build web --release
```

## Code Style Guidelines

### Naming Conventions

- **Classes**: PascalCase (e.g., `UserRepository`)
- **Files**: snake_case (e.g., `user_repository.dart`)
- **Variables/Functions**: camelCase (e.g., `getUserById()`)
- **Constants**: camelCase (e.g., `maxRetries`)
- **Private**: Leading underscore (e.g., `_private`)

### Imports

- Relative imports within the same feature
- Absolute imports for cross-feature and core imports

### Documentation

- Document public classes and methods
- Use `///` for public documentation
- Use `//` for internal comments

## Best Practices

### 1. **Widget Building**

```dart
// ✅ Good
return const SizedBox(
  height: AppSpacing.lg,
  child: Text('Hello'),
);

// ❌ Avoid
return SizedBox(
  height: 16,
  child: Text('Hello'),
);
```

### 2. **Error Handling**

```dart
// ✅ Good
try {
  final data = await repository.fetch();
} on NetworkException catch (e) {
  // Handle network error
} on ServerException catch (e) {
  // Handle server error
}

// ❌ Avoid
try {
  final data = await repository.fetch();
} catch (e) {
  // Generic catch
}
```

### 3. **State Management**

```dart
// ✅ Good - Use Provider
final data = ref.watch(dataProvider);

// ❌ Avoid - Direct API calls in widgets
final data = await apiClient.fetch();
```

## Testing

```bash
# Run unit tests
flutter test

# Run integration tests
flutter test integration_test

# Generate coverage
flutter test --coverage
```

## Git Workflow

### Branch Naming

- `feature/description` - New features
- `fix/description` - Bug fixes
- `refactor/description` - Code refactoring
- `docs/description` - Documentation

### Commit Messages

- Use present tense: "Add feature" not "Added feature"
- Be descriptive: "Add user login screen" not "Update code"

## Future Development

### Phase 1: Foundation ✅

- Project structure
- Design system
- Core utilities
- Network layer

### Phase 2: Features

- Authentication
- Product browsing
- Shopping cart
- Checkout & payment

### Phase 3: Advanced

- Push notifications
- Order tracking
- User reviews
- Analytics

## Contributing

1. Ensure code follows style guidelines
2. Test your changes
3. Update documentation if needed
4. Submit pull request with clear description

## Support

For issues and questions, please create an issue in the repository.

## License

This project is private and proprietary.

---

**Last Updated**: 2024
**Version**: 1.0.0
