# WordPress Integration - Technical Documentation

## 🎯 Overview

The Salesian Province Flutter app now integrates with WordPress REST API to fetch real-time data from https://donboscoguwahati.org/

## ✅ What's Been Implemented

### 1. WordPress Service (`lib/services/wordpress_service.dart`)

Complete WordPress REST API client with methods:

- ✅ `fetchPosts()` - Fetch news articles with pagination, search, categories
- ✅ `fetchPostById()` - Get single post details
- ✅ `fetchBirthdays()` - Fetch birthday wishes from custom post type
- ✅ `fetchCirculars()` - Fetch notifications/circulars
- ✅ `fetchEvents()` - Fetch events (extensible)
- ✅ `fetchCategories()` - Get all categories
- ✅ `fetchPages()` - Fetch WordPress pages
- ✅ Helper methods for extracting images, authors, excerpts

**Features:**
- Automatic fallback mechanisms
- HTML stripping from content
- Featured image extraction
- Author name extraction
- ACF custom fields support
- Error handling with graceful degradation

### 2. Model Classes

#### `lib/models/wordpress_post.dart`
- Converts WordPress JSON to clean Dart objects
- Handles embedded media and author data
- Calculates read time automatically
- Determines if post is "new" (within 7 days)
- Provides `toMap()` for easy widget integration

#### `lib/models/birthday_wish.dart`
- Converts birthday custom post to Dart object
- Extracts name, photo, date, message, designation
- Supports multiple fallback strategies
- Provides formatted output for UI

### 3. Updated Widgets

#### Birthday Wishes Widget
**File:** `lib/presentation/home_screen/widgets/birthday_wishes_widget.dart`

**Changes:**
- ✅ Fetches birthdays from WordPress on init
- ✅ Shows loading spinner during fetch
- ✅ Falls back to sample data if fetch fails
- ✅ Hides widget if no birthdays found
- ✅ Maintains all original animations and UI

**API Endpoint:** `/wp-json/wp/v2/birthdays`

#### Flash News Widget
**File:** `lib/presentation/home_screen/widgets/flash_news_widget.dart`

**Changes:**
- ✅ Changed from StatelessWidget to StatefulWidget
- ✅ Fetches latest 4 news posts on init
- ✅ Shows loading spinner
- ✅ Displays "No news available" if empty
- ✅ Formats dates dynamically (Today, Yesterday, X days ago)
- ✅ Maintains horizontal scroll and card design

**API Endpoint:** `/wp-json/wp/v2/posts?per_page=4&_embed=true`

#### News Screen
**File:** `lib/presentation/news_screen/news_screen.dart`

**Changes:**
- ✅ Removed hardcoded mock data
- ✅ Fetches real posts from WordPress
- ✅ Pagination support (loads more on scroll)
- ✅ Search with 500ms debounce
- ✅ Pull-to-refresh functionality
- ✅ Loading states for initial load and pagination
- ✅ All filtering and categorization maintained

**API Endpoint:** `/wp-json/wp/v2/posts?page=X&per_page=10&_embed=true`

#### Notifications Screen
**File:** `lib/presentation/notifications_screen/notifications_screen.dart`

**Changes:**
- ✅ Fetches circulars from WordPress
- ✅ Falls back to recent posts if no circulars found
- ✅ Maps WordPress data to notification format
- ✅ Supports attachments (PDF, images, links)
- ✅ All swipe actions and multi-select maintained
- ✅ Pull-to-refresh refreshes from WordPress

**API Endpoints:**
- Primary: `/wp-json/wp/v2/circulars?per_page=20&_embed=true`
- Fallback: `/wp-json/wp/v2/posts?per_page=10&_embed=true`

## 📊 Data Flow

```
┌─────────────────┐
│   WordPress     │
│   REST API      │
└────────┬────────┘
         │
         │ HTTP GET
         │
┌────────▼────────┐
│  WordPressService│
│   (Singleton)    │
└────────┬────────┘
         │
         │ Parse JSON
         │
┌────────▼────────┐
│  Model Classes  │
│ (Post, Birthday)│
└────────┬────────┘
         │
         │ toMap()
         │
┌────────▼────────┐
│   UI Widgets    │
│ (Display Data)  │
└─────────────────┘
```

## 🔧 Configuration

### Base URL
Located in: `lib/services/wordpress_service.dart`

```dart
static const String baseUrl = 'https://donboscoguwahati.org';
static const String apiBase = '$baseUrl/wp-json/wp/v2';
```

To change WordPress site:
1. Update `baseUrl` in `wordpress_service.dart`
2. Rebuild the app

### Timeouts
```dart
connectTimeout: const Duration(seconds: 30),
receiveTimeout: const Duration(seconds: 30),
```

### Pagination
```dart
// Default values
int page = 1;
int perPage = 10;

// Customizable per widget
```

## 🎨 UI States

### Loading States
Each widget shows appropriate loading indicators:
- **Birthday Wishes:** Circular progress centered
- **Flash News:** Circular progress centered
- **News Screen:** Circular progress centered initially, bottom progress for pagination
- **Notifications:** Circular progress centered

### Empty States
- **Birthday Wishes:** Widget hidden (shrinks)
- **Flash News:** "No news available" text
- **News Screen:** "No articles found" with clear filters button
- **Notifications:** Custom empty state widget

### Error States
All widgets gracefully degrade:
1. Try primary endpoint
2. Try fallback endpoints
3. Use sample/empty data
4. Show appropriate UI

## 🔍 API Response Format

### WordPress Post Response (Simplified)
```json
{
  "id": 123,
  "title": {"rendered": "Post Title"},
  "content": {"rendered": "<p>Content...</p>"},
  "excerpt": {"rendered": "<p>Excerpt...</p>"},
  "date": "2026-01-20T10:00:00",
  "link": "https://donboscoguwahati.org/post-slug/",
  "categories": [1, 5],
  "_embedded": {
    "author": [{"name": "Author Name"}],
    "wp:featuredmedia": [{
      "source_url": "https://example.com/image.jpg",
      "media_details": {
        "sizes": {
          "medium_large": {"source_url": "..."}
        }
      }
    }]
  },
  "acf": {
    "custom_field": "value"
  }
}
```

### Birthday Custom Post (Expected)
```json
{
  "id": 456,
  "title": {"rendered": "Fr. John Doe"},
  "date": "2026-01-20T00:00:00",
  "_embedded": {
    "wp:featuredmedia": [{
      "source_url": "https://example.com/photo.jpg"
    }]
  },
  "acf": {
    "birthday_date": "20 January",
    "birthday_message": "Happy Birthday!",
    "designation": "Fr."
  }
}
```

## 🚀 Testing

### Manual Testing

1. **Test API Endpoints:**
   ```bash
   # News
   curl https://donboscoguwahati.org/wp-json/wp/v2/posts
   
   # Birthdays
   curl https://donboscoguwahati.org/wp-json/wp/v2/birthdays
   
   # Circulars
   curl https://donboscoguwahati.org/wp-json/wp/v2/circulars
   ```

2. **Test in App:**
   - Run app: `flutter run`
   - Check debug console for API calls
   - Test pull-to-refresh on all screens
   - Test search functionality
   - Test pagination (scroll to bottom of news)
   - Test offline behavior (turn off wifi)

### Debug Logging

All services log errors to console:
```dart
debugPrint('Error fetching posts: $e');
```

Monitor Flutter console to see API calls and errors.

## 🔐 Security

### Current Implementation
- ✅ Public API access (no authentication)
- ✅ HTTPS only (donboscoguwahati.org has SSL)
- ✅ No API keys required
- ✅ No user credentials stored

### Future Security Enhancements
Consider implementing:
- JWT authentication for restricted content
- API rate limiting
- Content delivery network (CDN)
- Image optimization

## 📦 Dependencies

### Already in `pubspec.yaml`:
- ✅ `dio: ^5.4.0` - HTTP client (already installed)
- ✅ `cached_network_image: ^3.3.1` - Image caching
- ✅ `connectivity_plus: ^6.1.4` - Network detection
- ✅ `shared_preferences: ^2.2.2` - Local storage

### No New Dependencies Required! 🎉

## 🐛 Known Issues & Solutions

### Issue: Birthdays not showing
**Solution:** 
- Check WordPress has "birthdays" custom post type with REST API enabled
- Verify ACF fields are configured
- Check featured images are uploaded

### Issue: Images not loading
**Solution:**
- Verify featured images are set in WordPress
- Check image URLs are accessible publicly
- Clear app cache

### Issue: Slow loading
**Solution:**
- Check internet connection
- Consider increasing timeout values
- Implement image size optimization in WordPress
- Add local caching (future enhancement)

## 🚀 Future Enhancements

### Phase 2 Features:
1. **Local Caching**
   - Cache posts locally using Hive/SQLite
   - Offline mode with cached data
   - Smart cache invalidation

2. **Push Notifications**
   - Firebase Cloud Messaging integration
   - WordPress plugin to send notifications
   - Background sync

3. **Advanced Features**
   - User authentication
   - Comments and reactions
   - Bookmarks/favorites
   - Share functionality
   - Deep linking to specific posts

4. **Performance**
   - Image lazy loading
   - Pagination improvements
   - Background data refresh

## 📝 Maintenance

### Adding New Features

1. **Add new custom post type support:**
   - Create method in `wordpress_service.dart`
   - Create model class if needed
   - Update widget to fetch and display

2. **Modify API endpoints:**
   - Update `wordpress_service.dart` endpoint strings
   - Test new endpoints
   - Update fallback logic if needed

3. **Change data display:**
   - Models provide `toMap()` for easy widget integration
   - Modify widget code to display new fields
   - Maintain loading/error states

### Updating WordPress

When updating WordPress:
- Verify REST API still works (test endpoints)
- Check ACF plugin compatibility
- Test custom post types after update
- Monitor app for errors after WP update

## 📊 Performance Metrics

### Expected Performance:
- **Initial load:** 2-5 seconds (depends on network)
- **Pagination:** 1-2 seconds
- **Pull-to-refresh:** 1-3 seconds
- **Image loading:** Progressive (cached after first load)

### Optimization Tips:
1. Use WordPress image optimization plugins
2. Enable WordPress caching
3. Use CDN for media files
4. Optimize image sizes before upload

## ✅ Checklist for Go-Live

- [ ] WordPress Custom Post Types configured
- [ ] ACF fields created and tested
- [ ] Sample birthdays published
- [ ] Sample circulars published
- [ ] News posts have featured images
- [ ] REST API endpoints tested in browser
- [ ] App tested with real data
- [ ] Pull-to-refresh works
- [ ] Search functionality works
- [ ] Images load correctly
- [ ] Error states display properly
- [ ] Loading states show correctly

---

**Implementation Date:** January 21, 2026
**Version:** 1.0.0
**Status:** ✅ Ready for WordPress Configuration

For WordPress setup, see: `WORDPRESS_SETUP.md`
