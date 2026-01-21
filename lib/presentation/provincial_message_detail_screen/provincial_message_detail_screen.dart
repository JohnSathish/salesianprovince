import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';

class ProvincialMessageDetailScreen extends StatelessWidget {
  const ProvincialMessageDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: AppTheme.surfaceDark,
      appBar: AppBar(
        title: const Text('Provincial Message'),
        backgroundColor: AppTheme.cardDark,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header with Profile Image
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    AppTheme.cardDark,
                    AppTheme.surfaceDark,
                  ],
                ),
              ),
              padding: EdgeInsets.all(5.w),
              child: Column(
                children: [
                  // Profile Image with Golden Border
                  Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: const LinearGradient(
                        colors: [
                          Color(0xFFFFD700),
                          Color(0xFFFFA500),
                        ],
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFFFFD700).withOpacity(0.4),
                          blurRadius: 20,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    padding: const EdgeInsets.all(5),
                    child: Container(
                      width: 35.w,
                      height: 35.w,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                      ),
                      child: ClipOval(
                        child: Image.asset(
                          'assets/images/fr_provincial.jpg',
                          width: 35.w,
                          height: 35.w,
                          fit: BoxFit.cover,
                          semanticLabel: 'Rev. Fr. Sebastian Kuricheal SDB',
                          errorBuilder: (context, error, stackTrace) {
                            // Fallback to URL if local image not found
                            return CustomImageWidget(
                              imageUrl: 'https://donboscoguwahati.org/wp-content/uploads/2024/12/Fr.-Provincial-scaled.jpg',
                              width: 35.w,
                              height: 35.w,
                              fit: BoxFit.cover,
                              semanticLabel: 'Rev. Fr. Sebastian Kuricheal SDB',
                            );
                          },
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: 2.h),

                  // Provincial Name and Title
                  Text(
                    'Rev. Fr. Sebastian Kuricheal, SDB',
                    style: theme.textTheme.headlineSmall?.copyWith(
                      color: AppTheme.pureWhite,
                      fontWeight: FontWeight.w800,
                      fontSize: 20,
                    ),
                    textAlign: TextAlign.center,
                  ),

                  SizedBox(height: 1.h),

                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 4.w,
                      vertical: 0.8.h,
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
                      style: theme.textTheme.titleSmall?.copyWith(
                        color: AppTheme.primaryNavy,
                        fontWeight: FontWeight.w700,
                        fontSize: 14,
                        letterSpacing: 0.8,
                      ),
                    ),
                  ),

                  SizedBox(height: 1.h),

                  Text(
                    'Province of Mary Help of Christians, Guwahati',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: AppTheme.softGray,
                      fontSize: 13,
                    ),
                    textAlign: TextAlign.center,
                  ),

                  SizedBox(height: 2.h),

                  // Golden Divider
                  Container(
                    width: 30.w,
                    height: 3,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [
                          Colors.transparent,
                          Color(0xFFFFD700),
                          Colors.transparent,
                        ],
                      ),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ],
              ),
            ),

            // Message Content
            Padding(
              padding: EdgeInsets.all(5.w),
              child: Container(
                decoration: BoxDecoration(
                  color: AppTheme.cardDark,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.3),
                      blurRadius: 15,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                padding: EdgeInsets.all(5.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Opening Quote
                    CustomIconWidget(
                      iconName: 'format_quote',
                      color: const Color(0xFFFFD700),
                      size: 32,
                    ),

                    SizedBox(height: 2.h),

                    // Greeting
                    Text(
                      'Dear Members of the Salesian Family,',
                      style: theme.textTheme.titleMedium?.copyWith(
                        color: AppTheme.pureWhite,
                        fontWeight: FontWeight.w700,
                        fontSize: 17,
                        height: 1.5,
                      ),
                    ),

                    SizedBox(height: 2.h),

                    // Full Message
                    _buildParagraph(
                      context,
                      'With a heart filled with gratitude to God and trust in Mary Help of Christians, I warmly welcome you to the official website of the Salesian Province of Mary Help of Christians, Guwahati.',
                    ),

                    _buildParagraph(
                      context,
                      'Our Province, rooted in the rich cultural diversity of Northeast India, continues to journey faithfully in the spirit of St John Bosco, committed to the education, evangelisation, and holistic development of the young, especially the poor and the most vulnerable. Inspired by Don Bosco\'s dream and guided by his preventive system of reason, religion, and loving-kindness, we strive to be signs and bearers of God\'s love among the young.',
                    ),

                    _buildParagraph(
                      context,
                      'The Salesians of this Province are engaged in a wide range of apostolates: schools and colleges, university, parishes and missions, technical institutions, youth centres, social action initiatives, and formation houses. In all these ministries, our primary mission remains unchanged—to accompany young people, help them discover the meaning of life, and lead them to become good Christians and upright citizens.',
                    ),

                    _buildParagraph(
                      context,
                      'This website is a window into our life and mission. It seeks to share our activities, initiatives, reflections, and stories of hope, while also fostering communion among Salesians, members of the Salesian Family, collaborators, alumni, and friends of Don Bosco. I invite you to explore these pages, stay connected with us, and walk with us in our mission for the young.',
                    ),

                    _buildParagraph(
                      context,
                      'I express my sincere gratitude to all Salesians, lay collaborators, benefactors, parents, and well-wishers who generously support our mission. Your partnership and encouragement strengthen our commitment to serve with joy, creativity, and dedication.',
                    ),

                    _buildParagraph(
                      context,
                      'May St John Bosco continue to inspire us, and may Mary Help of Christians guide and protect our Province as we journey forward in hope.',
                    ),

                    SizedBox(height: 3.h),

                    // Signature Section
                    Container(
                      padding: EdgeInsets.all(4.w),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            AppTheme.brightPurple.withValues(alpha: 0.2),
                            AppTheme.accentPurple.withValues(alpha: 0.1),
                          ],
                        ),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: const Color(0xFFFFD700).withValues(alpha: 0.3),
                          width: 1.5,
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'With prayers and best wishes,',
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: AppTheme.softGray,
                              fontStyle: FontStyle.italic,
                              fontSize: 14,
                            ),
                          ),
                          SizedBox(height: 1.h),
                          Text(
                            'Rev. Fr. Sebastian Kuricheal, SDB',
                            style: theme.textTheme.titleMedium?.copyWith(
                              color: AppTheme.pureWhite,
                              fontWeight: FontWeight.w800,
                              fontSize: 16,
                            ),
                          ),
                          SizedBox(height: 0.5.h),
                          Text(
                            'Provincial',
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: const Color(0xFFFFD700),
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(height: 3.h),
          ],
        ),
      ),
    );
  }

  Widget _buildParagraph(BuildContext context, String text) {
    final theme = Theme.of(context);
    return Padding(
      padding: EdgeInsets.only(bottom: 2.h),
      child: Text(
        text,
        style: theme.textTheme.bodyLarge?.copyWith(
          color: AppTheme.softGray,
          height: 1.8,
          fontSize: 15,
        ),
        textAlign: TextAlign.justify,
      ),
    );
  }
}
