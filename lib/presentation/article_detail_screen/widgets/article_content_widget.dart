import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

/// Article content widget with optimized typography and reading experience
class ArticleContentWidget extends StatelessWidget {
  final Map<String, dynamic> article;
  final double fontSize;

  const ArticleContentWidget({
    super.key,
    required this.article,
    required this.fontSize,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 3.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Article summary
          if (article['summary'] != null) ...[
            Container(
              padding: EdgeInsets.all(3.w),
              decoration: BoxDecoration(
                color: theme.colorScheme.primary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: theme.colorScheme.primary.withValues(alpha: 0.3),
                  width: 1,
                ),
              ),
              child: Text(
                article['summary'] as String,
                style: theme.textTheme.bodyLarge?.copyWith(
                  fontSize: fontSize,
                  fontWeight: FontWeight.w500,
                  height: 1.6,
                  color: theme.colorScheme.onSurface,
                ),
              ),
            ),
            SizedBox(height: 3.h),
          ],

          // Article content paragraphs
          ..._buildContentParagraphs(context, (article['content'] ?? article['excerpt'] ?? 'No content available.') as String),

          SizedBox(height: 3.h),

          // Tags section
          if (article['tags'] != null &&
              (article['tags'] as List).isNotEmpty) ...[
            Wrap(
              spacing: 2.w,
              runSpacing: 1.h,
              children: (article['tags'] as List).map((tag) {
                return Container(
                  padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 1.h),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.surface,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: theme.colorScheme.outline,
                      width: 1,
                    ),
                  ),
                  child: Text(
                    '#${tag as String}',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.primary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                );
              }).toList(),
            ),
            SizedBox(height: 3.h),
          ],
        ],
      ),
    );
  }

  List<Widget> _buildContentParagraphs(BuildContext context, String content) {
    final theme = Theme.of(context);
    final paragraphs = content.split('\n\n');

    return paragraphs.map((paragraph) {
      return Padding(
        padding: EdgeInsets.only(bottom: 2.h),
        child: Text(
          paragraph.trim(),
          style: theme.textTheme.bodyLarge?.copyWith(
            fontSize: fontSize,
            height: 1.8,
            color: theme.colorScheme.onSurface,
            letterSpacing: 0.3,
          ),
          textAlign: TextAlign.justify,
        ),
      );
    }).toList();
  }
}
