import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../services/wordpress_service.dart';
import '../../../models/wordpress_post.dart';

class FlashNewsWidget extends StatefulWidget {
  const FlashNewsWidget({super.key});

  @override
  State<FlashNewsWidget> createState() => _FlashNewsWidgetState();
}

class _FlashNewsWidgetState extends State<FlashNewsWidget> {
  List<Map<String, dynamic>> _newsItems = [];
  bool _isLoading = true;
  final _wordPressService = WordPressService.instance;

  @override
  void initState() {
    super.initState();
    _loadNews();
  }

  /// Load latest news from WordPress
  Future<void> _loadNews() async {
    try {
      setState(() => _isLoading = true);
      
      final postsData = await _wordPressService.fetchPosts(perPage: 4);
      
      if (postsData.isNotEmpty) {
        final posts = postsData
            .map((data) => WordPressPost.fromJson(data).toMap())
            .toList();
        
        if (mounted) {
          setState(() {
            _newsItems = posts;
            _isLoading = false;
          });
        }
      } else {
        _loadFallbackData();
      }
    } catch (e) {
      debugPrint('Error loading news: $e');
      _loadFallbackData();
    }
  }

  /// Load fallback data if WordPress fetch fails
  void _loadFallbackData() {
    if (mounted) {
      setState(() {
        _newsItems = [
          {
            "id": 1,
            "title": "Annual Youth Festival 2026",
            "thumbnail": "https://images.unsplash.com/photo-1578768261684-60b878ec71da",
            "semanticLabel": "Youth Festival",
            "isNew": true,
            "date": DateTime.now(),
          },
        ];
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 4.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Flash News',
                style: theme.textTheme.titleLarge?.copyWith(
                  color: AppTheme.pureWhite,
                ),
              ),
              GestureDetector(
                onTap: () {
                  if (AppRoutes.routes.containsKey('/news-screen')) {
                    Navigator.of(
                      context,
                      rootNavigator: true,
                    ).pushNamed('/news-screen');
                  }
                },
                child: Text(
                  'View All',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: AppTheme.brightPurple,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 2.h),
        SizedBox(
          height: 28.h,
          child: _isLoading
              ? Center(
                  child: CircularProgressIndicator(
                    color: AppTheme.brightPurple,
                  ),
                )
              : _newsItems.isEmpty
                  ? Center(
                      child: Text(
                        'No news available',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: AppTheme.softGray,
                        ),
                      ),
                    )
                  : ListView.separated(
                      padding: EdgeInsets.symmetric(horizontal: 4.w),
                      scrollDirection: Axis.horizontal,
                      itemCount: _newsItems.length,
                      separatorBuilder: (context, index) => SizedBox(width: 3.w),
                      itemBuilder: (context, index) {
                        final item = _newsItems[index];
                        return _buildNewsCard(context, item, theme);
                      },
                    ),
        ),
      ],
    );
  }

  Widget _buildNewsCard(
    BuildContext context,
    Map<String, dynamic> item,
    ThemeData theme,
  ) {
    return GestureDetector(
      onTap: () {
        if (AppRoutes.routes.containsKey('/article-detail-screen')) {
          Navigator.of(
            context,
            rootNavigator: true,
          ).pushNamed('/article-detail-screen');
        }
      },
      child: Container(
        width: 70.w,
        decoration: BoxDecoration(
          color: AppTheme.cardDark,
          borderRadius: BorderRadius.circular(16),
          boxShadow: AppTheme.getCardShadow(),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Thumbnail with New Badge
            Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(16),
                  ),
                  child: CustomImageWidget(
                    imageUrl: item["thumbnail"],
                    width: double.infinity,
                    height: 16.h,
                    fit: BoxFit.cover,
                    semanticLabel: item["semanticLabel"],
                  ),
                ),
                item["isNew"] == true
                    ? Positioned(
                        top: 2.h,
                        right: 3.w,
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 3.w,
                            vertical: 0.5.h,
                          ),
                          decoration: BoxDecoration(
                            color: AppTheme.alertYellow,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            'NEW',
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: AppTheme.primaryNavy,
                              fontWeight: FontWeight.w700,
                              fontSize: 10.sp,
                            ),
                          ),
                        ),
                      )
                    : const SizedBox.shrink(),
              ],
            ),

            // Content
            Padding(
              padding: EdgeInsets.all(3.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item["title"],
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: AppTheme.pureWhite,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 1.h),
                  Row(
                    children: [
                      CustomIconWidget(
                        iconName: 'calendar_today',
                        color: AppTheme.mediumGray,
                        size: 14,
                      ),
                      SizedBox(width: 1.w),
                      Text(
                        _formatDate(item["date"]),
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: AppTheme.mediumGray,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Format date for display
  String _formatDate(dynamic date) {
    try {
      if (date is DateTime) {
        final now = DateTime.now();
        final difference = now.difference(date);
        
        if (difference.inDays == 0) {
          return 'Today';
        } else if (difference.inDays == 1) {
          return 'Yesterday';
        } else if (difference.inDays < 7) {
          return '${difference.inDays} days ago';
        } else {
          return '${date.day} ${_getMonthName(date.month)} ${date.year}';
        }
      }
      return date.toString();
    } catch (e) {
      return 'Unknown';
    }
  }

  String _getMonthName(int month) {
    const months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    return months[month - 1];
  }
}
