import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../widgets/custom_icon_widget.dart';

/// Bottom toolbar widget for PDF viewer with page navigation and zoom controls
class PdfToolbarWidget extends StatelessWidget {
  final int currentPage;
  final int totalPages;
  final double currentZoom;
  final VoidCallback onPreviousPage;
  final VoidCallback onNextPage;
  final VoidCallback onZoomIn;
  final VoidCallback onZoomOut;
  final VoidCallback onResetZoom;
  final VoidCallback onToggleThumbnails;
  final VoidCallback onToggleSearch;

  const PdfToolbarWidget({
    super.key,
    required this.currentPage,
    required this.totalPages,
    required this.currentZoom,
    required this.onPreviousPage,
    required this.onNextPage,
    required this.onZoomIn,
    required this.onZoomOut,
    required this.onResetZoom,
    required this.onToggleThumbnails,
    required this.onToggleSearch,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 12,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildPageNavigation(theme),
              SizedBox(height: 1.h),
              _buildToolbarActions(theme),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPageNavigation(ThemeData theme) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        IconButton(
          icon: CustomIconWidget(
            iconName: 'chevron_left',
            color: currentPage > 0
                ? theme.colorScheme.onSurface
                : theme.colorScheme.onSurface.withValues(alpha: 0.3),
            size: 28,
          ),
          onPressed: currentPage > 0 ? onPreviousPage : null,
        ),
        Expanded(
          child: Center(
            child: Text(
              'Page ${currentPage + 1} of $totalPages',
              style: theme.textTheme.bodyLarge?.copyWith(
                color: theme.colorScheme.onSurface,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
        IconButton(
          icon: CustomIconWidget(
            iconName: 'chevron_right',
            color: currentPage < totalPages - 1
                ? theme.colorScheme.onSurface
                : theme.colorScheme.onSurface.withValues(alpha: 0.3),
            size: 28,
          ),
          onPressed: currentPage < totalPages - 1 ? onNextPage : null,
        ),
      ],
    );
  }

  Widget _buildToolbarActions(ThemeData theme) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _buildToolbarButton(
          theme: theme,
          icon: 'grid_view',
          label: 'Pages',
          onPressed: onToggleThumbnails,
        ),
        _buildToolbarButton(
          theme: theme,
          icon: 'search',
          label: 'Search',
          onPressed: onToggleSearch,
        ),
        _buildToolbarButton(
          theme: theme,
          icon: 'zoom_out',
          label: 'Zoom Out',
          onPressed: currentZoom > 0.5 ? onZoomOut : null,
        ),
        _buildZoomIndicator(theme),
        _buildToolbarButton(
          theme: theme,
          icon: 'zoom_in',
          label: 'Zoom In',
          onPressed: currentZoom < 3.0 ? onZoomIn : null,
        ),
      ],
    );
  }

  Widget _buildToolbarButton({
    required ThemeData theme,
    required String icon,
    required String label,
    required VoidCallback? onPressed,
  }) {
    final isEnabled = onPressed != null;

    return InkWell(
      onTap: onPressed,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 0.8.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CustomIconWidget(
              iconName: icon,
              color: isEnabled
                  ? theme.colorScheme.primary
                  : theme.colorScheme.onSurface.withValues(alpha: 0.3),
              size: 24,
            ),
            SizedBox(height: 0.3.h),
            Text(
              label,
              style: theme.textTheme.labelSmall?.copyWith(
                color: isEnabled
                    ? theme.colorScheme.onSurface
                    : theme.colorScheme.onSurface.withValues(alpha: 0.3),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildZoomIndicator(ThemeData theme) {
    return InkWell(
      onTap: onResetZoom,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 0.8.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              '${(currentZoom * 100).toInt()}%',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 0.3.h),
            Text(
              'Reset',
              style: theme.textTheme.labelSmall?.copyWith(
                color: theme.colorScheme.onSurface,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
