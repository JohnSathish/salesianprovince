import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

/// WordPress REST API Service
/// Fetches data from Don Bosco Guwahati WordPress site
class WordPressService {
  static WordPressService? _instance;
  static WordPressService get instance => _instance ??= WordPressService._();

  WordPressService._();

  // WordPress site URL
  static const String baseUrl = 'https://donboscoguwahati.org';
  static const String apiBase = '$baseUrl/wp-json/wp/v2';

  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: apiBase,
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
    ),
  );

  /// Fetch news/posts from WordPress
  /// 
  /// Parameters:
  /// - [page]: Page number for pagination (default: 1)
  /// - [perPage]: Number of posts per page (default: 10)
  /// - [categoryId]: Filter by category ID (optional)
  /// - [search]: Search query (optional)
  Future<List<Map<String, dynamic>>> fetchPosts({
    int page = 1,
    int perPage = 10,
    int? categoryId,
    String? search,
  }) async {
    try {
      final queryParams = {
        'page': page,
        'per_page': perPage,
        '_embed': true, // Include media and author data
      };

      if (categoryId != null) {
        queryParams['categories'] = categoryId;
      }

      if (search != null && search.isNotEmpty) {
        queryParams['search'] = search;
      }

      // Try custom post type first, fallback to regular posts
      var response;
      try {
        debugPrint('Fetching from /province_news endpoint...');
        response = await _dio.get(
          '/province_news',
          queryParameters: queryParams,
        );
        debugPrint('Successfully fetched from province_news endpoint');
      } catch (e) {
        debugPrint('province_news endpoint not available, trying /posts: $e');
        response = await _dio.get(
          '/posts',
          queryParameters: queryParams,
        );
      }

      if (response.statusCode == 200) {
        return List<Map<String, dynamic>>.from(response.data);
      }
      return [];
    } catch (e) {
      debugPrint('Error fetching posts: $e');
      return [];
    }
  }

  /// Fetch single post by ID
  Future<Map<String, dynamic>?> fetchPostById(int postId) async {
    try {
      final response = await _dio.get(
        '/posts/$postId',
        queryParameters: {'_embed': true},
      );

      if (response.statusCode == 200) {
        return response.data as Map<String, dynamic>;
      }
      return null;
    } catch (e) {
      debugPrint('Error fetching post: $e');
      return null;
    }
  }

  /// Fetch birthday wishes from custom post type
  /// 
  /// Note: The endpoint might be '/birthdays' or '/birthday_wishes'
  /// depending on your WordPress Custom Post Type setup
  Future<List<Map<String, dynamic>>> fetchBirthdays({
    int page = 1,
    int perPage = 20,
  }) async {
    try {
      // Try common custom post type endpoints
      final endpoints = ['birthdays', 'birthday_wishes', 'birthday'];
      
      for (final endpoint in endpoints) {
        try {
          final response = await _dio.get(
            '/$endpoint',
            queryParameters: {
              'page': page,
              'per_page': perPage,
              '_embed': true,
              'orderby': 'date',
              'order': 'asc',
            },
          );

          if (response.statusCode == 200) {
            return List<Map<String, dynamic>>.from(response.data);
          }
        } catch (e) {
          continue; // Try next endpoint
        }
      }

      // Fallback: Try to get from posts with specific category
      return await _fetchBirthdaysFromPosts();
    } catch (e) {
      debugPrint('Error fetching birthdays: $e');
      return [];
    }
  }

  /// Fallback method to fetch birthdays from regular posts
  Future<List<Map<String, dynamic>>> _fetchBirthdaysFromPosts() async {
    try {
      // Try to find birthday category
      final categories = await fetchCategories();
      final birthdayCategory = categories.firstWhere(
        (cat) => (cat['name'] as String).toLowerCase().contains('birthday'),
        orElse: () => {},
      );

      if (birthdayCategory.isNotEmpty) {
        return await fetchPosts(
          categoryId: birthdayCategory['id'] as int,
          perPage: 20,
        );
      }
      return [];
    } catch (e) {
      debugPrint('Error fetching birthdays from posts: $e');
      return [];
    }
  }

  /// Fetch circulars (can be used as notifications)
  Future<List<Map<String, dynamic>>> fetchCirculars({
    int page = 1,
    int perPage = 10,
  }) async {
    try {
      // Try custom post type endpoint
      final endpoints = ['circulars', 'circular', 'notifications'];
      
      for (final endpoint in endpoints) {
        try {
          final response = await _dio.get(
            '/$endpoint',
            queryParameters: {
              'page': page,
              'per_page': perPage,
              '_embed': true,
              'orderby': 'date',
              'order': 'desc',
            },
          );

          if (response.statusCode == 200) {
            return List<Map<String, dynamic>>.from(response.data);
          }
        } catch (e) {
          continue;
        }
      }

      return [];
    } catch (e) {
      debugPrint('Error fetching circulars: $e');
      return [];
    }
  }

  /// Fetch events from custom post type
  Future<List<Map<String, dynamic>>> fetchEvents({
    int page = 1,
    int perPage = 10,
    bool upcomingOnly = true,
  }) async {
    try {
      final endpoints = ['events', 'event'];
      
      for (final endpoint in endpoints) {
        try {
          final response = await _dio.get(
            '/$endpoint',
            queryParameters: {
              'page': page,
              'per_page': perPage,
              '_embed': true,
              'orderby': 'date',
              'order': upcomingOnly ? 'asc' : 'desc',
            },
          );

          if (response.statusCode == 200) {
            return List<Map<String, dynamic>>.from(response.data);
          }
        } catch (e) {
          continue;
        }
      }

      return [];
    } catch (e) {
      debugPrint('Error fetching events: $e');
      return [];
    }
  }

  /// Fetch hero sliders for home page carousel
  Future<List<Map<String, dynamic>>> fetchHeroSliders({
    int perPage = 10,
  }) async {
    try {
      debugPrint('🔍 Fetching hero sliders from: $apiBase/hero_sliders');
      
      // Simplified query without complex ordering
      var response = await _dio.get(
        '/hero_sliders',
        queryParameters: {
          'per_page': perPage,
          '_embed': true,
        },
      );
      
      debugPrint('📡 Hero sliders response status: ${response.statusCode}');

      if (response.statusCode == 200) {
        final slides = List<Map<String, dynamic>>.from(response.data);
        
        // Check if featured media has 401 error and fetch manually if needed
        for (var slide in slides) {
          if (slide['featured_media'] != null && slide['featured_media'] != 0) {
            // Check if _embedded has error
            final embedded = slide['_embedded'] as Map<String, dynamic>?;
            final media = embedded?['wp:featuredmedia'] as List?;
            if (media != null && media.isNotEmpty) {
              final firstMedia = media.first as Map<String, dynamic>?;
              if (firstMedia?['code'] == 'rest_forbidden') {
                // Featured media returned 401, fetch it separately
                try {
                  final mediaResponse = await _dio.get('/media/${slide['featured_media']}');
                  if (mediaResponse.statusCode == 200) {
                    // Add the media data to _embedded
                    if (slide['_embedded'] == null) {
                      slide['_embedded'] = {};
                    }
                    slide['_embedded']['wp:featuredmedia'] = [mediaResponse.data];
                  }
                } catch (e) {
                  debugPrint('Error fetching media ${slide['featured_media']}: $e');
                }
              }
            }
          }
        }
        
        return slides;
      }
      return [];
    } catch (e) {
      debugPrint('Error fetching hero sliders: $e');
      return [];
    }
  }

  /// Fetch categories
  Future<List<Map<String, dynamic>>> fetchCategories() async {
    try {
      final response = await _dio.get('/categories');

      if (response.statusCode == 200) {
        return List<Map<String, dynamic>>.from(response.data);
      }
      return [];
    } catch (e) {
      debugPrint('Error fetching categories: $e');
      return [];
    }
  }

  /// Fetch media by ID
  Future<Map<String, dynamic>?> fetchMedia(int mediaId) async {
    try {
      final response = await _dio.get('/media/$mediaId');

      if (response.statusCode == 200) {
        return response.data as Map<String, dynamic>;
      }
      return null;
    } catch (e) {
      debugPrint('Error fetching media: $e');
      return null;
    }
  }

  /// Fetch pages (for about, contact, etc.)
  Future<List<Map<String, dynamic>>> fetchPages({
    int page = 1,
    int perPage = 10,
  }) async {
    try {
      final response = await _dio.get(
        '/pages',
        queryParameters: {
          'page': page,
          'per_page': perPage,
          '_embed': true,
        },
      );

      if (response.statusCode == 200) {
        return List<Map<String, dynamic>>.from(response.data);
      }
      return [];
    } catch (e) {
      debugPrint('Error fetching pages: $e');
      return [];
    }
  }

  /// Extract featured image URL from post data
  String? getFeaturedImageUrl(Map<String, dynamic> post, {String size = 'medium_large'}) {
    try {
      if (post['_embedded'] != null) {
        final embedded = post['_embedded'] as Map<String, dynamic>;
        if (embedded['wp:featuredmedia'] != null) {
          final media = (embedded['wp:featuredmedia'] as List).first as Map<String, dynamic>;
          
          // Try to get specific size
          if (media['media_details'] != null) {
            final mediaDetails = media['media_details'] as Map<String, dynamic>;
            if (mediaDetails['sizes'] != null && mediaDetails['sizes'][size] != null) {
              return mediaDetails['sizes'][size]['source_url'] as String?;
            }
          }
          
          // Fallback to full size
          return media['source_url'] as String?;
        }
      }

      // Fallback: check if featured_media is present
      if (post['featured_media'] != null && post['featured_media'] != 0) {
        // You might need to fetch the media separately
        return null;
      }

      return null;
    } catch (e) {
      debugPrint('Error extracting featured image: $e');
      return null;
    }
  }

  /// Extract author name from post data
  String getAuthorName(Map<String, dynamic> post) {
    try {
      if (post['_embedded'] != null) {
        final embedded = post['_embedded'] as Map<String, dynamic>;
        if (embedded['author'] != null) {
          final author = (embedded['author'] as List).first as Map<String, dynamic>;
          return author['name'] as String? ?? 'Unknown';
        }
      }
      return 'Unknown';
    } catch (e) {
      debugPrint('Error extracting author: $e');
      return 'Unknown';
    }
  }

  /// Extract excerpt/snippet from post
  String getExcerpt(Map<String, dynamic> post, {int maxLength = 150}) {
    try {
      String excerpt = '';

      // Try excerpt field first
      if (post['excerpt'] != null && post['excerpt']['rendered'] != null) {
        excerpt = stripHtmlTags(post['excerpt']['rendered'] as String);
      }

      // Fallback to content
      if (excerpt.isEmpty && post['content'] != null) {
        excerpt = stripHtmlTags(post['content']['rendered'] as String);
      }

      // Truncate if needed
      if (excerpt.length > maxLength) {
        excerpt = excerpt.substring(0, maxLength) + '...';
      }

      return excerpt;
    } catch (e) {
      debugPrint('Error extracting excerpt: $e');
      return '';
    }
  }

  /// Extract full content from post
  String getContent(Map<String, dynamic> post) {
    try {
      if (post['content'] != null && post['content']['rendered'] != null) {
        return post['content']['rendered'] as String;
      }
      return '';
    } catch (e) {
      debugPrint('Error extracting content: $e');
      return '';
    }
  }

  /// Strip HTML tags from string
  String stripHtmlTags(String html) {
    return html
        .replaceAll(RegExp(r'<[^>]*>'), '')
        .replaceAll('&nbsp;', ' ')
        .replaceAll('&amp;', '&')
        .replaceAll('&lt;', '<')
        .replaceAll('&gt;', '>')
        .replaceAll('&quot;', '"')
        .replaceAll('&#39;', "'")
        .trim();
  }

  /// Get custom field value (requires ACF or similar plugin)
  dynamic getCustomField(Map<String, dynamic> post, String fieldName) {
    try {
      if (post['acf'] != null) {
        final acf = post['acf'] as Map<String, dynamic>;
        return acf[fieldName];
      }
      
      // Try meta field
      if (post['meta'] != null) {
        final meta = post['meta'] as Map<String, dynamic>;
        return meta[fieldName];
      }
      
      return null;
    } catch (e) {
      debugPrint('Error getting custom field: $e');
      return null;
    }
  }

  /// Fetch About Province content
  Future<Map<String, dynamic>?> fetchAboutProvince() async {
    try {
      debugPrint('🔍 Fetching about province from: $apiBase/about_province');
      var response = await _dio.get(
        '/about_province',
        queryParameters: {
          'per_page': 1,
        },
      );
      
      if (response.statusCode == 200 && response.data is List && (response.data as List).isNotEmpty) {
        return (response.data as List).first as Map<String, dynamic>;
      }
      return null;
    } catch (e) {
      debugPrint('Error fetching about province: $e');
      return null;
    }
  }

  /// Fetch upcoming events
  Future<List<Map<String, dynamic>>> fetchUpcomingEvents({
    int perPage = 10,
  }) async {
    try {
      debugPrint('🔍 Fetching upcoming events from: $apiBase/upcoming_events');
      var response = await _dio.get(
        '/upcoming_events',
        queryParameters: {
          'per_page': perPage,
        },
      );
      
      if (response.statusCode == 200) {
        return List<Map<String, dynamic>>.from(response.data);
      }
      return [];
    } catch (e) {
      debugPrint('Error fetching upcoming events: $e');
      return [];
    }
  }

  /// Fetch gallery albums
  Future<List<Map<String, dynamic>>> fetchGalleryAlbums({
    int perPage = 20,
  }) async {
    try {
      debugPrint('📷 Fetching gallery albums from: $apiBase/province_photo_album');
      
      // Try province_photo_album custom post type first
      try {
        var response = await _dio.get(
          '/province_photo_album',
          queryParameters: {
            'per_page': perPage,
            '_embed': true,
            'orderby': 'date',
            'order': 'desc',
          },
        );
        
        if (response.statusCode == 200) {
          debugPrint('✅ Successfully fetched ${(response.data as List).length} albums from province_photo_album');
          return List<Map<String, dynamic>>.from(response.data);
        }
      } catch (e) {
        debugPrint('⚠️ province_photo_album endpoint not available, trying fallback: $e');
        
        // Fallback to old gallery endpoint
        var response = await _dio.get(
          '/gallery',
          queryParameters: {
            'per_page': perPage,
            '_embed': true,
          },
        );
        
        if (response.statusCode == 200) {
          debugPrint('✅ Successfully fetched albums from /gallery fallback');
          return List<Map<String, dynamic>>.from(response.data);
        }
      }
      
      return [];
    } catch (e) {
      debugPrint('❌ Error fetching gallery albums: $e');
      return [];
    }
  }

  /// Fetch houses
  Future<List<Map<String, dynamic>>> fetchHouses({
    int perPage = 50,
  }) async {
    try {
      debugPrint('🏠 Fetching houses from: $apiBase/province_house');
      
      // Try province_house custom post type first
      try {
        var response = await _dio.get(
          '/province_house',
          queryParameters: {
            'per_page': perPage,
            '_embed': true, // Include featured media
            'orderby': 'title',
            'order': 'asc',
          },
        );
        
        if (response.statusCode == 200) {
          final houses = List<Map<String, dynamic>>.from(response.data);
          debugPrint('✅ Successfully fetched ${houses.length} houses from province_house');
          return houses;
        }
      } catch (e) {
        debugPrint('⚠️ province_house endpoint not available, trying fallback: $e');
        
        // Fallback to old houses endpoint
        var response = await _dio.get(
          '/houses',
          queryParameters: {
            'per_page': perPage,
            '_embed': true,
          },
        );
        
        if (response.statusCode == 200) {
          debugPrint('✅ Successfully fetched houses from /houses fallback');
          return List<Map<String, dynamic>>.from(response.data);
        }
      }
      
      return [];
    } catch (e) {
      debugPrint('❌ Error fetching houses: $e');
      return [];
    }
  }
}
