# Salesian Province - Mobile App

A modern Flutter-based mobile application for the Province of Mary Help of Christians, Guwahati. The app connects with WordPress to deliver news, birthday wishes, notifications, and more to the Salesian community.

## ✨ Features

- 📰 **News & Updates** - Real-time news from WordPress
- 🎂 **Birthday Wishes** - Celebrate community members' birthdays
- 📢 **Notifications** - Circulars and announcements
- 📅 **Events** - Upcoming province events
- 🖼️ **Photo Gallery** - Community photos
- 👤 **Profile** - User profile and settings
- 🔍 **Search** - Find news and updates quickly
- 🌙 **Dark Theme** - Beautiful dark UI with purple accents

## 🔗 WordPress Integration

This app integrates with **https://donboscoguwahati.org/** to fetch real-time content:

- News articles from WordPress posts
- Birthday wishes from custom post types
- Notifications from circulars
- Featured images and media

See `QUICKSTART.md` for immediate setup and `WORDPRESS_SETUP.md` for detailed WordPress configuration.

## 📋 Prerequisites

- Flutter SDK (^3.9.0)
- Dart SDK
- Android Studio / VS Code with Flutter extensions
- Android SDK / Xcode (for iOS development)
- WordPress site with REST API enabled (for content management)

## 🛠️ Installation

1. Clone the repository or open in your IDE

2. Install dependencies:
```bash
flutter pub get
```

3. Run the application:
```bash
flutter run
```

The app will automatically fetch content from WordPress!

## 📚 Documentation

- **`QUICKSTART.md`** - Get started in 5 minutes
- **`WORDPRESS_SETUP.md`** - Configure WordPress custom post types
- **`WORDPRESS_INTEGRATION_README.md`** - Technical implementation details

## 📁 Project Structure

```
salesianprovince/
├── android/                    # Android-specific configuration
├── ios/                        # iOS-specific configuration
├── lib/
│   ├── core/                   # Core utilities and exports
│   ├── models/                 # Data models
│   │   ├── wordpress_post.dart
│   │   └── birthday_wish.dart
│   ├── services/               # API services
│   │   ├── supabase_service.dart
│   │   └── wordpress_service.dart  # ⭐ WordPress REST API
│   ├── presentation/           # UI screens and widgets
│   │   ├── home_screen/
│   │   │   └── widgets/        # Birthday, News, Events widgets
│   │   ├── news_screen/        # News listing
│   │   ├── notifications_screen/  # Notifications/Circulars
│   │   ├── event_detail_screen/
│   │   ├── profile_screen/
│   │   └── ...
│   ├── routes/                 # Application routing
│   ├── theme/                  # Dark theme configuration
│   ├── widgets/                # Reusable UI components
│   └── main.dart               # Application entry point
├── assets/                     # Static assets (images)
├── env.json                    # Environment configuration
├── pubspec.yaml                # Project dependencies
├── README.md                   # This file
├── QUICKSTART.md              # ⭐ Quick start guide
├── WORDPRESS_SETUP.md         # ⭐ WordPress configuration
└── WORDPRESS_INTEGRATION_README.md  # ⭐ Technical docs
```

## 🧩 Adding Routes

To add new routes to the application, update the `lib/routes/app_routes.dart` file:

```dart
import 'package:flutter/material.dart';
import 'package:package_name/presentation/home_screen/home_screen.dart';

class AppRoutes {
  static const String initial = '/';
  static const String home = '/home';

  static Map<String, WidgetBuilder> routes = {
    initial: (context) => const SplashScreen(),
    home: (context) => const HomeScreen(),
    // Add more routes as needed
  }
}
```

## 🎨 Theming

This project includes a comprehensive theming system with both light and dark themes:

```dart
// Access the current theme
ThemeData theme = Theme.of(context);

// Use theme colors
Color primaryColor = theme.colorScheme.primary;
```

The theme configuration includes:
- Color schemes for light and dark modes
- Typography styles
- Button themes
- Input decoration themes
- Card and dialog themes

## 📱 Responsive Design

The app is built with responsive design using the Sizer package:

```dart
// Example of responsive sizing
Container(
  width: 50.w, // 50% of screen width
  height: 20.h, // 20% of screen height
  child: Text('Responsive Container'),
)
```
## 🎯 WordPress Configuration

The app works with your existing WordPress posts out of the box! For full features:

1. **Enable REST API** in WordPress (enabled by default in WP 4.7+)
2. **Create Custom Post Types** for birthdays and circulars (see WORDPRESS_SETUP.md)
3. **Install ACF Plugin** for custom fields (optional but recommended)
4. **Publish Content** - birthdays, circulars, news articles

See detailed instructions in `WORDPRESS_SETUP.md`

## 📦 Deployment

Build the application for production:

```bash
# For Android
flutter build apk --release

# For iOS
flutter build ios --release
```

## 🔧 Key Dependencies

- **dio** ^5.4.0 - HTTP client for WordPress API
- **supabase_flutter** ^2.9.1 - Backend services
- **cached_network_image** ^3.3.1 - Image caching
- **sizer** ^2.0.15 - Responsive design
- **google_fonts** ^6.1.0 - Typography
- **flutter_slidable** ^4.0.3 - Swipe actions
- **carousel_slider** ^5.1.1 - Image carousels

## 🤝 Contributing

This app serves the Salesian Province of Mary Help of Christians, Guwahati. For content updates, use the WordPress admin panel at https://donboscoguwahati.org/wp-admin/

## 📞 Support

For WordPress content management questions, contact the Communications Office.
For technical/app issues, check the debug console or logs.

## 🙏 Acknowledgments
- Province of Mary Help of Christians, Guwahati
- Salesians of Don Bosco
- Built with [Flutter](https://flutter.dev) & [Dart](https://dart.dev)
- WordPress REST API Integration
- Styled with Material Design

---

**Province Website:** [donboscoguwahati.org](https://donboscoguwahati.org/)  
**App Version:** 1.0.0  
**Last Updated:** January 2026

Built with ❤️ for the Salesian Community
