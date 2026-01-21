import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';

import '../../core/app_export.dart';
import './widgets/about_province_widget.dart';
import './widgets/provincial_message_widget.dart';
import './widgets/birthday_wishes_widget.dart';
import './widgets/contact_links_widget.dart';
import './widgets/hero_carousel_widget.dart';
import './widgets/photo_gallery_widget.dart';
import './widgets/upcoming_events_widget.dart';
import './widgets/news_section_widget.dart';

class HomeScreenInitialPage extends StatefulWidget {
  const HomeScreenInitialPage({super.key});

  @override
  State<HomeScreenInitialPage> createState() => _HomeScreenInitialPageState();
}

class _HomeScreenInitialPageState extends State<HomeScreenInitialPage> {
  bool _isRefreshing = false;
  // Unique key for birthday widget to force rebuild on refresh
  Key _birthdayKey = UniqueKey();

  Future<void> _handleRefresh() async {
    setState(() => _isRefreshing = true);
    
    try {
      // Clear ALL cached images from WordPress site
      final imageCache = CachedNetworkImage.logLevel;
      await DefaultCacheManager().emptyCache();
      debugPrint('✅ Image cache cleared - fresh images will load');
      
      // Force rebuild of widgets with new keys (this will reload data from WordPress)
      setState(() {
        _birthdayKey = UniqueKey();
      });
      
      // Small delay for smooth UX
      await Future.delayed(const Duration(milliseconds: 800));
    } catch (e) {
      debugPrint('Error during refresh: $e');
    } finally {
      setState(() => _isRefreshing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppTheme.primaryNavy, AppTheme.secondaryPurple],
        ),
      ),
      child: SafeArea(
        child: RefreshIndicator(
          onRefresh: _handleRefresh,
          color: AppTheme.accentPurple,
          backgroundColor: AppTheme.surfaceDark,
          child: CustomScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            slivers: [
              // Custom App Bar
              SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Province of Mary Help of Christians',
                              style: theme.textTheme.headlineSmall?.copyWith(
                                color: AppTheme.pureWhite,
                                fontWeight: FontWeight.w700,
                                fontSize: 18,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            SizedBox(height: 0.5.h),
                            Text(
                              'Guwahati',
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: AppTheme.softGray,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: EdgeInsets.all(2.w),
                        decoration: BoxDecoration(
                          color: AppTheme.surfaceDark.withValues(alpha: 0.5),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: CustomIconWidget(
                          iconName: 'notifications',
                          color: AppTheme.pureWhite,
                          size: 24,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Hero Carousel
              SliverToBoxAdapter(child: HeroCarouselWidget()),

              SizedBox(height: 2.h).toSliver(),

              // About Province Section
              SliverToBoxAdapter(child: AboutProvinceWidget()),

              SizedBox(height: 2.h).toSliver(),

              // Provincial Message Section
              SliverToBoxAdapter(child: ProvincialMessageWidget()),

              SizedBox(height: 2.h).toSliver(),

              // Birthday Wishes Section
              SliverToBoxAdapter(child: BirthdayWishesWidget(key: _birthdayKey)),

              SizedBox(height: 2.h).toSliver(),

              // Upcoming Events Section
              SliverToBoxAdapter(child: UpcomingEventsWidget()),

              SizedBox(height: 3.h).toSliver(),

              // News Section
              SliverToBoxAdapter(child: NewsSectionWidget()),

              SizedBox(height: 2.h).toSliver(),

              // Photo Gallery Section
              SliverToBoxAdapter(child: PhotoGalleryWidget()),

              SizedBox(height: 2.h).toSliver(),

              // Contact Quick Links Section
              SliverToBoxAdapter(child: ContactLinksWidget()),

              SizedBox(height: 4.h).toSliver(),
            ],
          ),
        ),
      ),
    );
  }
}

extension SizedBoxSliver on SizedBox {
  Widget toSliver() {
    return SliverToBoxAdapter(child: this);
  }
}
