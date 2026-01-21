import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

/// Reusable section widget for profile screen
class ProfileSectionWidget extends StatelessWidget {
  final String title;
  final List<Widget> children;

  const ProfileSectionWidget({
    super.key,
    required this.title,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
      decoration: BoxDecoration(
        color: Color(0xFF1e1e3f),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 12,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.all(4.w),
            child: Text(
              title,
              style: theme.textTheme.titleMedium?.copyWith(
                color: Color(0xFF8b5cf6),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Divider(color: Colors.white.withValues(alpha: 0.1), height: 1),
          ...children,
        ],
      ),
    );
  }
}
