# Flutter Infrastructure Template

A comprehensive Flutter infrastructure template demonstrating production-ready patterns including **auto_route** navigation with guards, **Riverpod** state management, **responsive UI** design, and **feature-first architecture**.

## 📋 Table of Contents

- [Overview](#overview)
- [Features](#features)
- [Getting Started](#getting-started)
- [Architecture](#architecture)
- [Routing](#routing)
- [State Management](#state-management)
- [Responsive Design](#responsive-design)
- [Reusable Widgets](#reusable-widgets)
- [Code Generation](#code-generation)
- [Project Structure](#project-structure)
- [Best Practices](#best-practices)
- [Examples](#examples)

## 🎯 Overview

This template provides a solid foundation for building Flutter applications with:

- **Type-safe navigation** using auto_route v10
- **Powerful state management** with Riverpod
- **Responsive layouts** that work on mobile, tablet, and desktop
- **Feature-first architecture** for better organization
- **Reusable widget library** for consistent UI
- **Production-ready patterns** and best practices

## ✨ Features

### Implemented Features

1. **Authentication**
   - Login/Logout flow
   - Route guards for protected routes
   - Global authentication state management
   - Demo accounts (admin, manager, user roles)

2. **Dashboard**
   - Welcome message with user info
   - Statistics cards with metrics
   - Recent activity feed
   - Responsive grid layout

3. **Settings**
   - App preferences
   - Notification settings
   - About section with version info

4. **Profile**
   - User profile information
   - Role-based display
   - Profile editing (coming soon)

### Core Infrastructure

- **Auto Route** navigation with nested routes
- **Authentication guards** with role-based access
- **Global state managers** for auth and loading
- **Responsive utilities** for all screen sizes
- **Theme system** with Material 3
- **Error handling** and recovery

## 🚀 Getting Started

### Prerequisites

- Flutter 3.24.0 or higher
- Dart 3.6.0 or higher

### Installation

1. **Clone or download this template**

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run code generation** (required for auto_route and freezed)
   ```bash
   flutter pub run build_runner build --delete-conflicting-outputs
   ```

4. **Run the app**
   ```bash
   flutter run
   ```

### Demo Accounts

Try these test accounts (use any password with 6+ characters):

| Role | Email | Access Level |
|------|-------|--------------|
| **Admin** | admin@example.com | Full access (demonstrates admin guard) |
| **Manager** | manager@example.com | Manager privileges |
| **User** | user@example.com | Basic access |

## 🏗️ Architecture

This project follows a **feature-first architecture** with clean separation of concerns:

```
lib/
├── core/               # Core infrastructure
│   ├── router/        # Navigation configuration
│   ├── managers/      # Global state managers
│   └── storage/       # Storage key constants
├── features/          # Feature modules
│   ├── auth/
│   │   ├── application/   # State providers
│   │   ├── domain/        # Models & business logic
│   │   └── presentation/  # UI components
│   ├── dashboard/
│   ├── settings/
│   └── profile/
├── shared/            # Shared utilities
│   ├── constants/    # App-wide constants
│   ├── extensions/   # Dart extensions
│   ├── enums/        # Shared enumerations
│   └── utils/        # Utility functions
└── widgets/          # Reusable widgets
    ├── buttons/
    ├── forms/
    ├── dialogs/
    ├── layouts/
    └── async/
```

### Key Principles

1. **Feature-First**: Each feature is self-contained
2. **Clean Architecture**: Clear separation of application, domain, and presentation
3. **Reusability**: Shared code in `shared/` and `widgets/`
4. **Type Safety**: Freezed for immutable models, auto_route for navigation
5. **Testability**: Provider-based architecture makes testing easier

## 🧭 Routing

This template uses **auto_route v10** for type-safe navigation with nested routes and guards.

### Route Structure

```
/ (AuthRoute) ← initial route
/main (MainRoute)
  ├── dashboard (DashboardRoute)
  ├── settings (SettingsRoute)
  └── profile (ProfileRoute)
```

### Global Navigation Guard

The global guard in `AppRouter` handles authentication:

```dart
void _onNavigation(NavigationResolver resolver, StackRouter router) {
  final authState = ref.futureValue(authManagerProvider);
  final isAuthenticated = authState?.isAuthenticated ?? false;

  if (routesAllowedWithoutAuth.contains(resolver.route.name)) {
    if (isAuthenticated) {
      resolver.redirect(const DashboardRoute());
    } else {
      resolver.next();
    }
    return;
  }

  if (!isAuthenticated) {
    resolver.redirect(const AuthRoute());
    return;
  }

  resolver.next();
}
```

### Navigation Examples

```dart
// Navigate to a route
context.router.push(const DashboardRoute());

// Navigate with parameters
context.router.push(ProfileRoute(userId: '123'));

// Replace current route
context.router.replace(const SettingsRoute());

// Replace entire stack
context.router.replaceAll([const AuthRoute()]);
```

## 🔄 State Management

This template uses **Riverpod** for state management with various provider patterns.

### Provider Types Used

**1. StateProvider** - Simple mutable state
```dart
final selectedTabProvider = StateProvider<int>((ref) => 0);
```

**2. FutureProvider** - One-time async data
```dart
final dashboardProvider = FutureProvider<DashboardState>((ref) async {
  await Future.delayed(const Duration(seconds: 1));
  return const DashboardState(...);
});
```

**3. AsyncNotifierProvider** - Complex async state with methods
```dart
final authManagerProvider =
    AsyncNotifierProvider<AuthManager, AuthState>(AuthManager.new);

class AuthManager extends AsyncNotifier<AuthState> {
  @override
  Future<AuthState> build() async {
    return const AuthState();
  }

  Future<void> signIn(String email, String password) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      // Perform authentication
      return AuthState(isAuthenticated: true, user: user);
    });
  }
}
```

### Riverpod Extensions

Custom extensions for enhanced functionality:

```dart
// Safely get AsyncValue data
final user = ref.futureValue(userProvider);

// Cache provider for duration
ref.cacheFor(Duration(minutes: 5));
```

## 📱 Responsive Design

### Breakpoint System

| Device | Width | Breakpoint |
|--------|-------|------------|
| **Mobile** | < 850px | `kMobileBreakpoint` |
| **Tablet** | 850px - 1100px | `kTabletBreakpoint` |
| **Desktop** | >= 1100px | `kDesktopBreakpoint` |

### Responsive Widget

```dart
Responsive(
  mobile: MobileLayout(),
  tablet: TabletLayout(),
  desktop: DesktopLayout(),
)
```

### Context Extension

```dart
final padding = context.responsive<double>(
  mobile: 8.0,
  tablet: 12.0,
  desktop: 16.0,
);

// Check screen size
if (context.isMobile) {
  // Mobile-specific code
}
```

### Responsive Grid

```dart
ResponsiveGrid(
  mobileColumns: 1,
  tabletColumns: 2,
  desktopColumns: 3,
  children: [
    StatsCard(...),
    StatsCard(...),
    StatsCard(...),
  ],
)
```

## 🧩 Reusable Widgets

### AsyncValueWidget

```dart
AsyncValueWidget<User>(
  value: ref.watch(userProvider),
  builder: (user) => UserDetails(user: user),
)
```

### LoadingButton

```dart
LoadingButton(
  onPressed: () async {
    await saveData();
  },
  text: 'Save',
  icon: Icons.save,
)
```

### CustomTextField

```dart
CustomTextField(
  controller: emailController,
  labelText: 'Email',
  validator: Validators.email,
  keyboardType: TextInputType.emailAddress,
)

// Specialized variants
EmailTextField(controller: emailController)
PasswordTextField(controller: passwordController)
```

### AppDialog

```dart
await AppDialog.show(
  context: context,
  title: 'Confirm',
  child: Text('Are you sure?'),
  actions: [
    TextButton(
      onPressed: () => Navigator.pop(context),
      child: Text('Cancel'),
    ),
    ElevatedButton(
      onPressed: () => Navigator.pop(context, true),
      child: Text('Confirm'),
    ),
  ],
);
```

## ⚙️ Code Generation

### Generate Once

```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

### Watch Mode

```bash
flutter pub run build_runner watch --delete-conflicting-outputs
```

### What Gets Generated

- **`*.freezed.dart`** - Freezed models
- **`*.g.dart`** - JSON serialization
- **`auto_router.gr.dart`** - Route definitions

## 📁 Project Structure

### Feature Module Structure

```
feature_name/
├── application/           # State providers & notifiers
│   └── feature_provider.dart
├── domain/                # Business logic & models
│   ├── feature_state.dart
│   └── feature_model.dart
└── presentation/          # UI components
    ├── feature_page.dart
    └── widgets/
        └── feature_widget.dart
```

## 📚 Best Practices

### Naming Conventions

- **Files**: `snake_case.dart`
- **Classes**: `PascalCase`
- **Variables**: `camelCase`
- **Constants**: `kCamelCase`
- **Providers**: `featureNameProvider`

### State Management

1. Use the simplest provider type that works
2. Keep business logic in notifiers, not widgets
3. Use freezed for all state models
4. Handle errors with `AsyncValue.guard()`

### Navigation

1. Always use auto_route generated routes
2. Implement guards for protected routes
3. Use named routes for maintainability

## 💡 Examples

### Adding a New Feature

1. Create folder structure in `lib/features/new_feature/`
2. Create domain model with freezed
3. Create provider for state management
4. Create presentation layer (page + widgets)
5. Add route in `auto_router.dart`
6. Run code generation

### Creating a Provider

```dart
// Simple state
final counterProvider = StateProvider<int>((ref) => 0);

// Async data
final userProvider = FutureProvider<User>((ref) async {
  return await fetchUser();
});

// Complex state
final todosProvider =
    AsyncNotifierProvider<TodosNotifier, List<Todo>>(TodosNotifier.new);
```

### Using Responsive Design

```dart
// Responsive layout
return Responsive(
  mobile: Column(children: [...]),
  desktop: Row(children: [...]),
);

// Responsive value
final fontSize = context.responsive<double>(
  mobile: 14,
  tablet: 16,
  desktop: 18,
);

// Screen size check
if (context.isMobile) {
  return MobileWidget();
}
```

## 📝 License

This template is free to use for any purpose.

## 📬 Support

For questions, refer to:

- [Flutter Documentation](https://docs.flutter.dev/)
- [Auto Route Documentation](https://autoroute.vercel.app/)
- [Riverpod Documentation](https://riverpod.dev/)
- [Freezed Documentation](https://pub.dev/packages/freezed)

---

Built with ❤️ using Flutter
