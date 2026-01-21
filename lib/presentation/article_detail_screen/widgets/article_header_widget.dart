import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

/// Article header widget displaying hero image with gradient overlay and metadata
class ArticleHeaderWidget extends StatelessWidget {
  final Map<String, dynamic> article;
  final ScrollController scrollController;

  const ArticleHeaderWidget({
    super.key,
    required this.article,
    required this.scrollController,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return AnimatedBuilder(
      animation: scrollController,
      builder: (context, child) {
        final scrollOffset = scrollController.hasClients
            ? scrollController.offset
            : 0.0;
        final parallaxOffset = scrollOffset * 0.5;

        return SizedBox(
          height: 45.h,
          child: Stack(
            children: [
              // Hero image with parallax effect
              Positioned(
                top: -parallaxOffset,
                left: 0,
                right: 0,
                height: 50.h,
                child: CustomImageWidget(
                  imageUrl: (article['featuredImage'] ?? 
                             article['image'] ?? 
                             article['thumbnail'] ?? 
                             'https://donboscoguwahati.org/wp-content/uploads/2024/12/default-image.jpg') as String,
                  width: double.infinity,
                  height: 50.h,
                  fit: BoxFit.cover,
                  semanticLabel: (article['imageSemanticLabel'] ?? 
                                 article['title'] ?? 
                                 'Article image') as String,
                ),
              ),

              // Gradient overlay
              Positioned.fill(
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        Colors.black.withValues(alpha: 0.3),
                        Colors.black.withValues(alpha: 0.7),
                      ],
                      stops: const [0.0, 0.5, 1.0],
                    ),
                  ),
                ),
              ),

              // Article metadata
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Category badge
                      if (article['category'] != null)
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 3.w,
                            vertical: 0.8.h,
                          ),
                          decoration: BoxDecoration(
                            color: theme.colorScheme.primary,
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            (article['category'] ?? 'News') as String,
                            style: theme.textTheme.labelMedium?.copyWith(
                              color: theme.colorScheme.onPrimary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),

                      if (article['category'] != null) SizedBox(height: 1.5.h),

                      // Article title
                      Text(
                        (article['title'] ?? 'Article') as String,
                        style: theme.textTheme.headlineSmall?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                          height: 1.3,
                        ),
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                      ),

                      SizedBox(height: 1.5.h),

                      // Metadata row
                      Row(
                        children: [
                          if (article['author'] != null) ...[
                            CustomIconWidget(
                              iconName: 'person',
                              color: Colors.white.withValues(alpha: 0.9),
                              size: 16,
                            ),
                            SizedBox(width: 1.w),
                            Flexible(
                              child: Text(
                                (article['author'] ?? 'Unknown') as String,
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: Colors.white.withValues(alpha: 0.9),
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            SizedBox(width: 3.w),
                          ],

                          if (article['date'] != null) ...[
                            CustomIconWidget(
                              iconName: 'calendar_today',
                              color: Colors.white.withValues(alpha: 0.9),
                              size: 16,
                            ),
                            SizedBox(width: 1.w),
                            Text(
                              (article['date'] ?? 'Today') as String,
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: Colors.white.withValues(alpha: 0.9),
                              ),
                            ),
                            SizedBox(width: 3.w),
                          ],

                          if (article['readTime'] != null) ...[
                            CustomIconWidget(
                              iconName: 'schedule',
                              color: Colors.white.withValues(alpha: 0.9),
                              size: 16,
                            ),
                            SizedBox(width: 1.w),
                            Text(
                              '${article['readTime'] ?? 5} min read',
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: Colors.white.withValues(alpha: 0.9),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
