import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../widgets/custom_icon_widget.dart';

/// Action button widget for profile screen
class ProfileActionButtonWidget extends StatelessWidget {
  final String iconName;
  final String title;
  final VoidCallback onTap;
  final bool isDestructive;

  const ProfileActionButtonWidget({
    super.key,
    required this.iconName,
    required this.title,
    required this.onTap,
    this.isDestructive = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final buttonColor = isDestructive ? Color(0xFFef4444) : Color(0xFF8b5cf6);

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
            decoration: BoxDecoration(
              color: Color(0xFF1e1e3f),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: buttonColor.withValues(alpha: 0.3),
                width: 1,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.1),
                  blurRadius: 8,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CustomIconWidget(
                  iconName: iconName,
                  color: buttonColor,
                  size: 5.w,
                ),
                SizedBox(width: 2.w),
                Text(
                  title,
                  style: theme.textTheme.bodyLarge?.copyWith(
                    color: buttonColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
