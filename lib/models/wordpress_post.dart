/// Model class for WordPress Post
class WordPressPost {
  final int id;
  final String title;
  final String content;
  final String excerpt;
  final String? featuredImage;
  final DateTime date;
  final String author;
  final List<int> categories;
  final String link;
  final Map<String, dynamic>? customFields;

  WordPressPost({
    required this.id,
    required this.title,
    required this.content,
    required this.excerpt,
    this.featuredImage,
    required this.date,
    required this.author,
    required this.categories,
    required this.link,
    this.customFields,
  });

  /// Create WordPressPost from JSON
  factory WordPressPost.fromJson(Map<String, dynamic> json) {
    // Extract title
    final titleRendered = json['title']?['rendered'] as String? ?? 'Untitled';
    final title = _stripHtml(titleRendered);

    // Extract content
    final contentRendered = json['content']?['rendered'] as String? ?? '';
    
    // Extract excerpt
    final excerptRendered = json['excerpt']?['rendered'] as String? ?? '';
    final excerpt = _stripHtml(excerptRendered);

    // Extract featured image
    String? featuredImage;
    try {
      // First, try ACF field (for custom post types like province_news)
      if (json['acf'] != null && json['acf']['featured_image_url'] != null) {
        featuredImage = json['acf']['featured_image_url'] as String?;
        print('✅ Featured image from ACF: $featuredImage');
      }
      
      // If not found, try _embedded (for regular posts)
      if (featuredImage == null && json['_embedded'] != null) {
        final embedded = json['_embedded'] as Map<String, dynamic>;
        if (embedded['wp:featuredmedia'] != null && (embedded['wp:featuredmedia'] as List).isNotEmpty) {
          final media = (embedded['wp:featuredmedia'] as List).first as Map<String, dynamic>;
          
          // Try medium_large first, then full
          if (media['media_details']?['sizes']?['medium_large'] != null) {
            featuredImage = media['media_details']['sizes']['medium_large']['source_url'] as String?;
            print('✅ Featured image from _embedded (medium_large): $featuredImage');
          } else {
            featuredImage = media['source_url'] as String?;
            print('✅ Featured image from _embedded (source_url): $featuredImage');
          }
        } else {
          print('⚠️ No wp:featuredmedia in _embedded');
        }
      } else if (featuredImage == null) {
        print('⚠️ No _embedded data available');
      }
      
      // Final check - if still no image, try featured_media_src_url from json root
      if (featuredImage == null && json['featured_media_src_url'] != null) {
        featuredImage = json['featured_media_src_url'] as String?;
        print('✅ Featured image from featured_media_src_url: $featuredImage');
      }
      
      if (featuredImage == null) {
        print('❌ No featured image found for post ID: ${json['id']}');
      }
    } catch (e) {
      print('❌ Error extracting featured image: $e');
    }

    // Extract author
    String author = 'Unknown';
    try {
      if (json['_embedded'] != null) {
        final embedded = json['_embedded'] as Map<String, dynamic>;
        if (embedded['author'] != null && (embedded['author'] as List).isNotEmpty) {
          final authorData = (embedded['author'] as List).first as Map<String, dynamic>;
          author = authorData['name'] as String? ?? 'Unknown';
        }
      }
    } catch (e) {
      // Ignore errors
    }

    // Extract date
    DateTime date;
    try {
      date = DateTime.parse(json['date'] as String);
    } catch (e) {
      date = DateTime.now();
    }

    // Extract categories
    List<int> categories = [];
    try {
      if (json['categories'] != null) {
        categories = List<int>.from(json['categories'] as List);
      }
    } catch (e) {
      // Ignore errors
    }

    // Extract custom fields (ACF)
    Map<String, dynamic>? customFields;
    if (json['acf'] != null) {
      customFields = json['acf'] as Map<String, dynamic>;
    }

    return WordPressPost(
      id: json['id'] as int,
      title: title,
      content: contentRendered,
      excerpt: excerpt.isNotEmpty ? excerpt : (contentRendered.length > 150 
        ? _stripHtml(contentRendered).substring(0, 150) + '...' 
        : _stripHtml(contentRendered)),
      featuredImage: featuredImage,
      date: date,
      author: author,
      categories: categories,
      link: json['link'] as String? ?? '',
      customFields: customFields,
    );
  }

  /// Strip HTML tags
  static String _stripHtml(String html) {
    return html
        .replaceAll(RegExp(r'<[^>]*>'), '')
        .replaceAll('&nbsp;', ' ')
        .replaceAll('&amp;', '&')
        .replaceAll('&lt;', '<')
        .replaceAll('&gt;', '>')
        .replaceAll('&quot;', '"')
        .replaceAll('&#39;', "'")
        .replaceAll('&rsquo;', "'")
        .replaceAll('&lsquo;', "'")
        .replaceAll('&rdquo;', '"')
        .replaceAll('&ldquo;', '"')
        .trim();
  }

  /// Convert to Map for easy use in widgets
  Map<String, dynamic> toMap() {
    final imageUrl = featuredImage ?? 'https://donboscoguwahati.org/wp-content/uploads/2024/12/default-image.jpg';
    return {
      'id': id,
      'title': title,
      'content': content,
      'excerpt': excerpt,
      'thumbnail': imageUrl,
      'featuredImage': imageUrl, // Add this for compatibility
      'date': date,
      'author': author,
      'categories': categories,
      'link': link,
      'isNew': _isRecent(),
      'readTime': _calculateReadTime(),
      'semanticLabel': 'Article: $title by $author',
    };
  }

  /// Check if post is recent (within last 7 days)
  bool _isRecent() {
    final now = DateTime.now();
    final difference = now.difference(date);
    return difference.inDays <= 7;
  }

  /// Calculate estimated read time
  String _calculateReadTime() {
    final wordCount = _stripHtml(content).split(' ').length;
    final minutes = (wordCount / 200).ceil(); // Average reading speed: 200 words/min
    return '$minutes min read';
  }
}
