import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../widgets/custom_icon_widget.dart';

/// Bottom toolbar with bookmark, font size, and reading progress
class ArticleToolbarWidget extends StatelessWidget {
  final bool isBookmarked;
  final double fontSize;
  final double readingProgress;
  final VoidCallback onBookmarkToggle;
  final VoidCallback onFontSizeIncrease;
  final VoidCallback onFontSizeDecrease;

  const ArticleToolbarWidget({
    super.key,
    required this.isBookmarked,
    required this.fontSize,
    required this.readingProgress,
    required this.onBookmarkToggle,
    required this.onFontSizeIncrease,
    required this.onFontSizeDecrease,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      decoration: BoxDecoration(
        color: theme.cardColor,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 12,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Reading progress indicator
            LinearProgressIndicator(
              value: readingProgress,
              backgroundColor: theme.colorScheme.surface,
              valueColor: AlwaysStoppedAnimation<Color>(
                theme.colorScheme.primary,
              ),
              minHeight: 3,
            ),

            // Toolbar buttons
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.5.h),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  // Bookmark button
                  _buildToolbarButton(
                    context,
                    icon: isBookmarked ? 'bookmark' : 'bookmark_border',
                    label: 'Bookmark',
                    onTap: onBookmarkToggle,
                    isActive: isBookmarked,
                  ),

                  // Font size controls
                  Row(
                    children: [
                      _buildToolbarButton(
                        context,
                        icon: 'text_decrease',
                        label: 'A-',
                        onTap: onFontSizeDecrease,
                        isActive: false,
                      ),

                      SizedBox(width: 2.w),

                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 2.w,
                          vertical: 0.8.h,
                        ),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.surface,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          '${fontSize.toInt()}',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),

                      SizedBox(width: 2.w),

                      _buildToolbarButton(
                        context,
                        icon: 'text_increase',
                        label: 'A+',
                        onTap: onFontSizeIncrease,
                        isActive: false,
                      ),
                    ],
                  ),

                  // Reading progress percentage
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 3.w,
                      vertical: 1.h,
                    ),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.primary.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      children: [
                        CustomIconWidget(
                          iconName: 'auto_stories',
                          color: theme.colorScheme.primary,
                          size: 18,
                        ),
                        SizedBox(width: 1.w),
                        Text(
                          '${(readingProgress * 100).toInt()}%',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.primary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildToolbarButton(
    BuildContext context, {
    required String icon,
    required String label,
    required VoidCallback onTap,
    required bool isActive,
  }) {
    final theme = Theme.of(context);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 1.h),
        decoration: BoxDecoration(
          color: isActive
              ? theme.colorScheme.primary.withValues(alpha: 0.1)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CustomIconWidget(
              iconName: icon,
              color: isActive
                  ? theme.colorScheme.primary
                  : theme.colorScheme.onSurfaceVariant,
              size: 22,
            ),
            SizedBox(height: 0.5.h),
            Text(
              label,
              style: theme.textTheme.labelSmall?.copyWith(
                color: isActive
                    ? theme.colorScheme.primary
                    : theme.colorScheme.onSurfaceVariant,
                fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
