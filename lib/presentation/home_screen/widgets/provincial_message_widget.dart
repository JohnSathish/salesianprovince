import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class ProvincialMessageWidget extends StatelessWidget {
  const ProvincialMessageWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 4.w),
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              AppTheme.cardDark,
              AppTheme.surfaceDark.withValues(alpha: 0.9),
            ],
          ),
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: AppTheme.brightPurple.withOpacity(0.2),
              blurRadius: 20,
              offset: const Offset(0, 8),
            ),
            BoxShadow(
              color: Colors.black.withOpacity(0.3),
              blurRadius: 15,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Column(
          children: [
            // Header Section with Golden Accent
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    AppTheme.accentPurple,
                    AppTheme.brightPurple,
                  ],
                ),
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(24),
                ),
              ),
              padding: EdgeInsets.symmetric(vertical: 2.5.h, horizontal: 5.w),
              child: Row(
                children: [
                  // Crown Icon
                  Container(
                    padding: EdgeInsets.all(2.5.w),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFD700), // Golden color
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFFFFD700).withOpacity(0.5),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: CustomIconWidget(
                      iconName: 'star',
                      color: AppTheme.primaryNavy,
                      size: 22,
                    ),
                  ),
                  SizedBox(width: 3.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'PROVINCIAL MESSAGE',
                          style: theme.textTheme.titleLarge?.copyWith(
                            color: AppTheme.pureWhite,
                            fontWeight: FontWeight.w800,
                            fontSize: 19,
                            letterSpacing: 1.2,
                          ),
                        ),
                        SizedBox(height: 0.3.h),
                        Container(
                          width: 30.w,
                          height: 3,
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFD700),
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Content Section with Profile and Message
            Padding(
              padding: EdgeInsets.all(5.w),
              child: Column(
                children: [
                  // Profile Section
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Circular Profile Image with Golden Border
                      Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: const LinearGradient(
                            colors: [
                              Color(0xFFFFD700), // Golden
                              Color(0xFFFFA500), // Orange Gold
                            ],
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFFFFD700).withOpacity(0.4),
                              blurRadius: 15,
                              offset: const Offset(0, 5),
                            ),
                          ],
                        ),
                        padding: const EdgeInsets.all(4),
                        child: Container(
                          width: 24.w,
                          height: 24.w,
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                          ),
                          child: ClipOval(
                            child: Image.asset(
                              'assets/images/fr_provincial.jpg',
                              width: 24.w,
                              height: 24.w,
                              fit: BoxFit.cover,
                              semanticLabel: 'Rev. Fr. Sebastian Kuricheal SDB',
                              errorBuilder: (context, error, stackTrace) {
                                // Fallback to URL if local image not found
                                return CustomImageWidget(
                                  imageUrl: 'https://donboscoguwahati.org/wp-content/uploads/2024/12/Fr.-Provincial-scaled.jpg',
                                  width: 24.w,
                                  height: 24.w,
                                  fit: BoxFit.cover,
                                  semanticLabel: 'Rev. Fr. Sebastian Kuricheal SDB',
                                );
                              },
                            ),
                          ),
                        ),
                      ),
                      
                      SizedBox(width: 4.w),
                      
                      // Provincial Info
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(height: 1.h),
                            Text(
                              'Rev. Fr. Sebastian Kuricheal, SDB',
                              style: theme.textTheme.titleMedium?.copyWith(
                                color: AppTheme.pureWhite,
                                fontWeight: FontWeight.w800,
                                fontSize: 16,
                                height: 1.3,
                              ),
                            ),
                            SizedBox(height: 0.5.h),
                            Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 3.w,
                                vertical: 0.6.h,
                              ),
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  colors: [
                                    Color(0xFFFFD700),
                                    Color(0xFFFFA500),
                                  ],
                                ),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                'Provincial',
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: AppTheme.primaryNavy,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 12,
                                  letterSpacing: 0.5,
                                ),
                              ),
                            ),
                            SizedBox(height: 1.h),
                            Row(
                              children: [
                                CustomIconWidget(
                                  iconName: 'favorite',
                                  color: Colors.red.shade400,
                                  size: 16,
                                ),
                                SizedBox(width: 1.w),
                                Expanded(
                                  child: Text(
                                    'Serving with Love',
                                    style: theme.textTheme.bodySmall?.copyWith(
                                      color: AppTheme.softGray,
                                      fontStyle: FontStyle.italic,
                                      fontSize: 12,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 3.h),

                  // Greeting and Message Preview
                  Container(
                    padding: EdgeInsets.all(4.w),
                    decoration: BoxDecoration(
                      color: AppTheme.surfaceDark.withValues(alpha: 0.5),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: AppTheme.brightPurple.withValues(alpha: 0.3),
                        width: 1.5,
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Opening Quote Icon
                        CustomIconWidget(
                          iconName: 'format_quote',
                          color: const Color(0xFFFFD700),
                          size: 28,
                        ),
                        
                        SizedBox(height: 1.h),
                        
                        // Greeting
                        Text(
                          'Dear Members of the Salesian Family,',
                          style: theme.textTheme.titleSmall?.copyWith(
                            color: AppTheme.pureWhite,
                            fontWeight: FontWeight.w600,
                            fontSize: 15,
                            height: 1.5,
                          ),
                        ),
                        
                        SizedBox(height: 1.5.h),
                        
                        // Message Preview
                        Text(
                          'With a heart filled with gratitude to God and trust in Mary Help of Christians, I warmly welcome you to the official website of the Salesian Province of Mary Help of Christians, Guwahati.\n\n'
                          'Our Province, rooted in the rich cultural diversity of Northeast India, continues to journey faithfully in the spirit of St John Bosco...',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: AppTheme.softGray,
                            height: 1.7,
                            fontSize: 14,
                          ),
                          maxLines: 6,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 3.h),

                  // Read Full Message Button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.of(context).pushNamed('/provincial-message-detail');
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFFFD700),
                        foregroundColor: AppTheme.primaryNavy,
                        padding: EdgeInsets.symmetric(vertical: 2.h),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        elevation: 8,
                        shadowColor: const Color(0xFFFFD700).withOpacity(0.5),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Read Full Message',
                            style: theme.textTheme.titleMedium?.copyWith(
                              color: AppTheme.primaryNavy,
                              fontWeight: FontWeight.w800,
                              fontSize: 16,
                              letterSpacing: 0.5,
                            ),
                          ),
                          SizedBox(width: 2.w),
                          CustomIconWidget(
                            iconName: 'arrow_forward',
                            color: AppTheme.primaryNavy,
                            size: 22,
                          ),
                        ],
                      ),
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
}
