import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class ContactLinksWidget extends StatelessWidget {
  ContactLinksWidget({super.key});

  final List<Map<String, dynamic>> _contactCategories = [
    {
      "id": 1,
      "title": "Contact Us",
      "icon": "phone",
      "route": "/contact-screen",
    },
    {"id": 2, "title": "Our Houses", "icon": "home", "route": "/houses-screen"},
    {
      "id": 3,
      "title": "Dioceses",
      "icon": "church",
      "route": "/dioceses-screen",
    },
    {"id": 4, "title": "About Us", "icon": "info", "route": "/about-screen"},
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 4.w),
          child: Text(
            'Quick Links',
            style: theme.textTheme.titleLarge?.copyWith(
              color: AppTheme.pureWhite,
            ),
          ),
        ),
        SizedBox(height: 2.h),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 4.w),
          child: GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 3.w,
              mainAxisSpacing: 3.w,
              childAspectRatio: 1.5,
            ),
            itemCount: _contactCategories.length,
            itemBuilder: (context, index) {
              final category = _contactCategories[index];
              return _buildContactCard(context, category, theme);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildContactCard(
    BuildContext context,
    Map<String, dynamic> category,
    ThemeData theme,
  ) {
    return GestureDetector(
      onTap: () {
        final route = category["route"] as String?;
        if (route != null && route.isNotEmpty) {
          debugPrint('Navigating to: $route');
          Navigator.of(context).pushNamed(route);
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('${category["title"]} - Coming soon!'),
              duration: const Duration(seconds: 2),
            ),
          );
        }
      },
      child: Container(
        padding: EdgeInsets.all(4.w),
        decoration: BoxDecoration(
          color: AppTheme.cardDark,
          borderRadius: BorderRadius.circular(16),
          boxShadow: AppTheme.getCardShadow(),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: EdgeInsets.all(3.w),
              decoration: BoxDecoration(
                color: AppTheme.accentPurple.withValues(alpha: 0.2),
                shape: BoxShape.circle,
              ),
              child: CustomIconWidget(
                iconName: category["icon"],
                color: AppTheme.brightPurple,
                size: 28,
              ),
            ),
            SizedBox(height: 1.5.h),
            Text(
              category["title"],
              style: theme.textTheme.titleSmall?.copyWith(
                color: AppTheme.pureWhite,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
