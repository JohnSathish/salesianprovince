import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/app_export.dart';
import '../../../services/wordpress_service.dart';

class AboutProvinceWidget extends StatefulWidget {
  const AboutProvinceWidget({super.key});

  @override
  State<AboutProvinceWidget> createState() => _AboutProvinceWidgetState();
}

class _AboutProvinceWidgetState extends State<AboutProvinceWidget> {
  final _wordPressService = WordPressService.instance;
  Map<String, dynamic>? _aboutData;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadAboutProvince();
  }

  Future<void> _loadAboutProvince() async {
    try {
      final data = await _wordPressService.fetchAboutProvince();
      if (mounted) {
        setState(() {
          _aboutData = data;
          _isLoading = false;
        });
      }
    } catch (e) {
      debugPrint('Error loading about province: $e');
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  String _getContent() {
    if (_aboutData == null) {
      return 'The Salesian Province of Mary Help of Christians, Guwahati, serves the Catholic community and youth across Northeast India. Founded on the principles of Don Bosco, we are committed to education, spiritual growth, and community development.';
    }
    
    final rendered = _aboutData!['content']?['rendered'] ?? '';
    return _wordPressService.stripHtmlTags(rendered).trim();
  }

  String? _getProvinceImageUrl() {
    if (_aboutData == null) return null;
    
    final acf = _aboutData!['acf'] as Map<String, dynamic>? ?? {};
    return acf['featured_image_url'] ?? _wordPressService.getFeaturedImageUrl(_aboutData!);
  }

  void _openAboutProvincePage() {
    Navigator.of(context).pushNamed('/about-province-detail-screen');
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final provinceImageUrl = _getProvinceImageUrl();

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 4.w),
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
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Province Image (if available)
            if (provinceImageUrl != null) ...[
              ClipRRect(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
                child: CustomImageWidget(
                  imageUrl: provinceImageUrl,
                  width: double.infinity,
                  height: 200,
                  fit: BoxFit.cover,
                  semanticLabel: 'Province of Mary Help of Christians',
                ),
              ),
            ],
            
            // Content Section
            Padding(
              padding: EdgeInsets.all(5.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header with Icon
                  Row(
                    children: [
                      Container(
                        padding: EdgeInsets.all(3.w),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [AppTheme.brightPurple, AppTheme.accentPurple],
                          ),
                          borderRadius: BorderRadius.circular(14),
                          boxShadow: [
                            BoxShadow(
                              color: AppTheme.brightPurple.withOpacity(0.4),
                              blurRadius: 8,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        child: CustomIconWidget(
                          iconName: 'info',
                          color: AppTheme.pureWhite,
                          size: 26,
                        ),
                      ),
                      SizedBox(width: 3.w),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              _aboutData?['title']?['rendered'] ?? 'About the Province',
                              style: theme.textTheme.titleLarge?.copyWith(
                                color: AppTheme.pureWhite,
                                fontWeight: FontWeight.w700,
                                fontSize: 20,
                              ),
                            ),
                            SizedBox(height: 0.5.h),
                            Container(
                              width: 20.w,
                              height: 3,
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [AppTheme.brightPurple, Colors.transparent],
                                ),
                                borderRadius: BorderRadius.circular(2),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  
                  SizedBox(height: 3.h),
                  
                  // Content Text
                  _isLoading
                      ? Center(
                          child: CircularProgressIndicator(
                            color: AppTheme.brightPurple,
                          ),
                        )
                      : Text(
                          _getContent(),
                          style: theme.textTheme.bodyLarge?.copyWith(
                            color: AppTheme.softGray,
                            height: 1.6,
                            fontSize: 15,
                          ),
                          maxLines: 5,
                          overflow: TextOverflow.ellipsis,
                        ),
                  
                  SizedBox(height: 3.h),
                  
                  // Read More Button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        _openAboutProvincePage();
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.accentPurple,
                        foregroundColor: AppTheme.pureWhite,
                        padding: EdgeInsets.symmetric(vertical: 1.8.h),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                        elevation: 5,
                        shadowColor: AppTheme.accentPurple.withOpacity(0.5),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Read More',
                            style: theme.textTheme.bodyLarge?.copyWith(
                              color: AppTheme.pureWhite,
                              fontWeight: FontWeight.w700,
                              fontSize: 16,
                            ),
                          ),
                          SizedBox(width: 2.w),
                          CustomIconWidget(
                            iconName: 'arrow_forward',
                            color: AppTheme.pureWhite,
                            size: 20,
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
