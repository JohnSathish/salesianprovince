/// Model class for Birthday Wish
class BirthdayWish {
  final int id;
  final String name;
  final String? photo;
  final String date;
  final String message;
  final String? designation;

  BirthdayWish({
    required this.id,
    required this.name,
    required this.photo,
    required this.date,
    required this.message,
    this.designation,
  });

  /// Create BirthdayWish from WordPress JSON
  factory BirthdayWish.fromJson(Map<String, dynamic> json) {
    // Extract name from title
    final titleRendered = json['title']?['rendered'] as String? ?? 'Unknown';
    final name = _stripHtml(titleRendered);

    // Extract photo from featured image
    String? photo;
    try {
      if (json['_embedded'] != null) {
        final embedded = json['_embedded'] as Map<String, dynamic>;
        if (embedded['wp:featuredmedia'] != null && (embedded['wp:featuredmedia'] as List).isNotEmpty) {
          final media = (embedded['wp:featuredmedia'] as List).first as Map<String, dynamic>;
          photo = media['source_url'] as String?;
        }
      }
    } catch (e) {
      // Use default placeholder
    }

    // Extract date (could be from custom field or post date)
    String date = '';
    try {
      // Try to get from ACF field first
      if (json['acf'] != null && json['acf']['birthday_date'] != null) {
        date = json['acf']['birthday_date'] as String;
      } else if (json['meta'] != null && json['meta']['birthday_date'] != null) {
        date = json['meta']['birthday_date'] as String;
      } else {
        // Fallback to post date
        final postDate = DateTime.parse(json['date'] as String);
        date = '${postDate.day} ${_getMonthName(postDate.month)}';
      }
    } catch (e) {
      date = 'Unknown';
    }

    // Extract message from content or use default
    String message = 'Wishing you a blessed birthday filled with God\'s grace';
    try {
      if (json['content'] != null && json['content']['rendered'] != null) {
        final content = _stripHtml(json['content']['rendered'] as String);
        if (content.isNotEmpty) {
          message = content;
        }
      } else if (json['excerpt'] != null && json['excerpt']['rendered'] != null) {
        final excerpt = _stripHtml(json['excerpt']['rendered'] as String);
        if (excerpt.isNotEmpty) {
          message = excerpt;
        }
      }

      // Try custom field
      if (json['acf'] != null && json['acf']['birthday_message'] != null) {
        message = json['acf']['birthday_message'] as String;
      }
    } catch (e) {
      // Use default message
    }

    // Extract designation (Fr., Br., etc.)
    String? designation;
    try {
      if (json['acf'] != null && json['acf']['designation'] != null) {
        designation = json['acf']['designation'] as String;
      }
      
      // Try to extract from name
      if (name.toLowerCase().contains('fr.') || name.toLowerCase().contains('fr ')) {
        designation = 'Fr.';
      } else if (name.toLowerCase().contains('br.') || name.toLowerCase().contains('bro ')) {
        designation = 'Br.';
      } else if (name.toLowerCase().contains('sr.') || name.toLowerCase().contains('sister')) {
        designation = 'Sr.';
      }
    } catch (e) {
      // Ignore
    }

    return BirthdayWish(
      id: json['id'] as int,
      name: name,
      photo: photo,
      date: date,
      message: message,
      designation: designation,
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
        .trim();
  }

  /// Get month name
  static String _getMonthName(int month) {
    const months = [
      'January', 'February', 'March', 'April', 'May', 'June',
      'July', 'August', 'September', 'October', 'November', 'December'
    ];
    return months[month - 1];
  }

  /// Convert to Map for widget use
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'photo': photo ?? 'https://via.placeholder.com/400x400.png?text=No+Photo',
      'semanticLabel': 'Portrait of $name${designation != null ? " ($designation)" : ""}',
      'date': date,
      'message': message,
      'designation': designation,
    };
  }
}
