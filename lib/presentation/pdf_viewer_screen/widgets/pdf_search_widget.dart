import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../widgets/custom_icon_widget.dart';

/// Search widget for PDF viewer with result navigation
class PdfSearchWidget extends StatefulWidget {
  final String searchQuery;
  final List<int> searchResults;
  final int currentSearchIndex;
  final Function(String) onSearchChanged;
  final VoidCallback onNextResult;
  final VoidCallback onPreviousResult;
  final VoidCallback onClose;

  const PdfSearchWidget({
    super.key,
    required this.searchQuery,
    required this.searchResults,
    required this.currentSearchIndex,
    required this.onSearchChanged,
    required this.onNextResult,
    required this.onPreviousResult,
    required this.onClose,
  });

  @override
  State<PdfSearchWidget> createState() => _PdfSearchWidgetState();
}

class _PdfSearchWidgetState extends State<PdfSearchWidget> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _searchController.text = widget.searchQuery;
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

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
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.5.h),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildSearchField(theme),
              if (widget.searchResults.isNotEmpty) ...[
                SizedBox(height: 1.h),
                _buildSearchResults(theme),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSearchField(ThemeData theme) {
    return Row(
      children: [
        Expanded(
          child: Container(
            height: 6.h,
            decoration: BoxDecoration(
              color: theme.colorScheme.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(12),
            ),
            child: TextField(
              controller: _searchController,
              onChanged: widget.onSearchChanged,
              style: theme.textTheme.bodyLarge?.copyWith(
                color: theme.colorScheme.onSurface,
              ),
              decoration: InputDecoration(
                hintText: 'Search in document...',
                hintStyle: theme.textTheme.bodyLarge?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant.withValues(
                    alpha: 0.6,
                  ),
                ),
                prefixIcon: Padding(
                  padding: EdgeInsets.all(1.5.w),
                  child: CustomIconWidget(
                    iconName: 'search',
                    color: theme.colorScheme.onSurfaceVariant,
                    size: 22,
                  ),
                ),
                suffixIcon: _searchController.text.isNotEmpty
                    ? IconButton(
                        icon: CustomIconWidget(
                          iconName: 'clear',
                          color: theme.colorScheme.onSurfaceVariant,
                          size: 20,
                        ),
                        onPressed: () {
                          _searchController.clear();
                          widget.onSearchChanged('');
                        },
                      )
                    : null,
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 4.w,
                  vertical: 1.5.h,
                ),
              ),
            ),
          ),
        ),
        SizedBox(width: 2.w),
        IconButton(
          icon: CustomIconWidget(
            iconName: 'close',
            color: theme.colorScheme.onSurface,
            size: 24,
          ),
          onPressed: widget.onClose,
        ),
      ],
    );
  }

  Widget _buildSearchResults(ThemeData theme) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
      decoration: BoxDecoration(
        color: theme.colorScheme.primaryContainer.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            '${widget.currentSearchIndex + 1} of ${widget.searchResults.length} results',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurface,
              fontWeight: FontWeight.w500,
            ),
          ),
          Row(
            children: [
              IconButton(
                icon: CustomIconWidget(
                  iconName: 'keyboard_arrow_up',
                  color: theme.colorScheme.primary,
                  size: 24,
                ),
                onPressed: widget.onPreviousResult,
              ),
              SizedBox(width: 1.w),
              IconButton(
                icon: CustomIconWidget(
                  iconName: 'keyboard_arrow_down',
                  color: theme.colorScheme.primary,
                  size: 24,
                ),
                onPressed: widget.onNextResult,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
