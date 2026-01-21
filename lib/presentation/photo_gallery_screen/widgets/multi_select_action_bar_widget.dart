import 'package:flutter/material.dart';

import '../../../core/app_export.dart';
import '../../../widgets/custom_icon_widget.dart';

/// Action bar for multi-select mode
class MultiSelectActionBarWidget extends StatelessWidget {
  final int selectedCount;
  final VoidCallback onCancel;
  final VoidCallback onShare;
  final VoidCallback onDownload;
  final VoidCallback onFavorite;

  const MultiSelectActionBarWidget({
    super.key,
    required this.selectedCount,
    required this.onCancel,
    required this.onShare,
    required this.onDownload,
    required this.onFavorite,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      height: 64,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF8b5cf6), Color(0xFFa855f7)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              IconButton(
                onPressed: onCancel,
                icon: CustomIconWidget(
                  iconName: 'close',
                  color: Colors.white,
                  size: 24,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                '$selectedCount selected',
                style: theme.textTheme.titleMedium?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const Spacer(),
              IconButton(
                onPressed: onShare,
                icon: CustomIconWidget(
                  iconName: 'share',
                  color: Colors.white,
                  size: 24,
                ),
              ),
              IconButton(
                onPressed: onDownload,
                icon: CustomIconWidget(
                  iconName: 'download',
                  color: Colors.white,
                  size: 24,
                ),
              ),
              IconButton(
                onPressed: onFavorite,
                icon: CustomIconWidget(
                  iconName: 'favorite_border',
                  color: Colors.white,
                  size: 24,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
