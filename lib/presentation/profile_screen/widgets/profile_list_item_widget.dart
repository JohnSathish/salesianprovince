import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../widgets/custom_icon_widget.dart';

/// List item widget for profile sections
class ProfileListItemWidget extends StatelessWidget {
  final String iconName;
  final String title;
  final String? subtitle;
  final VoidCallback? onTap;
  final Widget? trailing;
  final bool showDivider;

  const ProfileListItemWidget({
    super.key,
    required this.iconName,
    required this.title,
    this.subtitle,
    this.onTap,
    this.trailing,
    this.showDivider = true,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      children: [
        InkWell(
          onTap: onTap,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
            child: Row(
              children: [
                Container(
                  width: 10.w,
                  height: 10.w,
                  decoration: BoxDecoration(
                    color: Color(0xFF8b5cf6).withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: CustomIconWidget(
                    iconName: iconName,
                    color: Color(0xFF8b5cf6),
                    size: 5.w,
                  ),
                ),
                SizedBox(width: 3.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: theme.textTheme.bodyLarge?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      subtitle != null
                          ? Padding(
                              padding: EdgeInsets.only(top: 0.5.h),
                              child: Text(
                                subtitle!,
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: Colors.white.withValues(alpha: 0.6),
                                ),
                              ),
                            )
                          : SizedBox.shrink(),
                    ],
                  ),
                ),
                trailing ??
                    (onTap != null
                        ? CustomIconWidget(
                            iconName: 'chevron_right',
                            color: Colors.white.withValues(alpha: 0.4),
                            size: 5.w,
                          )
                        : SizedBox.shrink()),
              ],
            ),
          ),
        ),
        showDivider
            ? Divider(
                color: Colors.white.withValues(alpha: 0.1),
                height: 1,
                indent: 4.w,
                endIndent: 4.w,
              )
            : SizedBox.shrink(),
      ],
    );
  }
}
