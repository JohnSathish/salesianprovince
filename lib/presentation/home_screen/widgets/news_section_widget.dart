import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../services/wordpress_service.dart';
import '../../../models/wordpress_post.dart';

class NewsSectionWidget extends StatefulWidget {
  const NewsSectionWidget({super.key});

  @override
  State<NewsSectionWidget> createState() => _NewsSectionWidgetState();
}

class _NewsSectionWidgetState extends State<NewsSectionWidget> {
  final _wordPressService = WordPressService.instance;
  List<Map<String, dynamic>> _news = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadNews();
  }

  Future<void> _loadNews() async {
    try {
      final postsData = await _wordPressService.fetchPosts(page: 1, perPage: 5);
      
      if (postsData.isNotEmpty) {
        final news = postsData
            .map((data) => WordPressPost.fromJson(data).toMap())
            .toList();
        
        if (mounted) {
          setState(() {
            _news = news;
            _isLoading = false;
          });
        }
      } else {
        if (mounted) {
          setState(() => _isLoading = false);
        }
      }
    } catch (e) {
      debugPrint('Error loading news: $e');
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  void _navigateToNews() {
    // Navigate to news screen (tab 1)
    Navigator.of(context, rootNavigator: true).pushReplacementNamed('/home-screen', arguments: 1);
  }

  void _openArticle(Map<String, dynamic> article) {
    debugPrint('📰 Opening article: ${article['title']}');
    debugPrint('Article ID: ${article['id']}');
    debugPrint('Article link: ${article['link']}');
    
    Navigator.of(context, rootNavigator: true)
        .pushNamed('/article-detail-screen', arguments: article);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    if (_isLoading) {
      return Padding(
        padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
        child: Center(
          child: CircularProgressIndicator(color: AppTheme.brightPurple),
        ),
      );
    }

    if (_news.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 4.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(2.5.w),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [AppTheme.brightPurple, AppTheme.accentPurple],
                      ),
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: AppTheme.brightPurple.withOpacity(0.4),
                          blurRadius: 8,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: CustomIconWidget(
                      iconName: 'article',
                      color: AppTheme.pureWhite,
                      size: 24,
                    ),
                  ),
                  SizedBox(width: 3.w),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Latest News',
                        style: theme.textTheme.titleLarge?.copyWith(
                          color: AppTheme.pureWhite,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Container(
                        width: 12.w,
                        height: 2.5,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [AppTheme.brightPurple, Colors.transparent],
                          ),
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              TextButton(
                onPressed: _navigateToNews,
                style: TextButton.styleFrom(
                  foregroundColor: AppTheme.brightPurple,
                  padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 1.h),
                ),
                child: Row(
                  children: [
                    Text(
                      'View All',
                      style: theme.textTheme.labelLarge?.copyWith(
                        color: AppTheme.brightPurple,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(width: 1.w),
                    CustomIconWidget(
                      iconName: 'arrow_forward',
                      color: AppTheme.brightPurple,
                      size: 16,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 2.h),
        SizedBox(
          height: 200,
          child: ListView.separated(
            padding: EdgeInsets.symmetric(horizontal: 4.w),
            scrollDirection: Axis.horizontal,
            itemCount: _news.length,
            separatorBuilder: (context, index) => SizedBox(width: 3.w),
            itemBuilder: (context, index) {
              final article = _news[index];
              return _buildNewsCard(context, article, theme);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildNewsCard(
    BuildContext context,
    Map<String, dynamic> article,
    ThemeData theme,
  ) {
    // Try multiple keys for featured image
    final imageUrl = article['featuredImage'] ?? 
                     article['thumbnail'] ?? 
                     article['featured_image'] ??
                     'https://donboscoguwahati.org/wp-content/uploads/2024/12/default-image.jpg';
    final title = article['title'] ?? 'News Article';
    final category = article['category'] ?? 'News';
    
    debugPrint('News card image URL: $imageUrl');

    return GestureDetector(
      onTap: () => _openArticle(article),
      child: Container(
        width: 280,
        decoration: BoxDecoration(
          color: AppTheme.cardDark,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.3),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image with category badge
            Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                  child: CustomImageWidget(
                    imageUrl: imageUrl,
                    width: 280,
                    height: 120,
                    fit: BoxFit.cover,
                    semanticLabel: title,
                  ),
                ),
                Positioned(
                  top: 8,
                  left: 8,
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 0.6.h),
                    decoration: BoxDecoration(
                      color: AppTheme.brightPurple,
                      borderRadius: BorderRadius.circular(8),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.3),
                          blurRadius: 4,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Text(
                      category,
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: AppTheme.pureWhite,
                        fontWeight: FontWeight.w700,
                        fontSize: 11,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            
            // Title and excerpt
            Expanded(
              child: Padding(
                padding: EdgeInsets.all(3.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: theme.textTheme.titleSmall?.copyWith(
                        color: AppTheme.pureWhite,
                        fontWeight: FontWeight.w700,
                        height: 1.3,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const Spacer(),
                    Row(
                      children: [
                        Icon(
                          Icons.access_time,
                          color: AppTheme.softGray,
                          size: 14,
                        ),
                        SizedBox(width: 1.w),
                        Text(
                          _formatDate(article['date']),
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: AppTheme.softGray,
                            fontSize: 11,
                          ),
                        ),
                        const Spacer(),
                        Icon(
                          Icons.arrow_forward,
                          color: AppTheme.brightPurple,
                          size: 16,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);

    if (difference.inDays == 0) {
      return 'Today';
    } else if (difference.inDays == 1) {
      return 'Yesterday';
    } else if (difference.inDays < 7) {
      return '${difference.inDays} days ago';
    } else {
      return '${date.day}/${date.month}/${date.year}';
    }
  }
}
