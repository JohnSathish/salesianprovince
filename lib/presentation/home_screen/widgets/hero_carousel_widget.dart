import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../services/wordpress_service.dart';

class HeroCarouselWidget extends StatefulWidget {
  const HeroCarouselWidget({super.key});

  @override
  State<HeroCarouselWidget> createState() => _HeroCarouselWidgetState();
}

class _HeroCarouselWidgetState extends State<HeroCarouselWidget> {
  int _currentIndex = 0;
  final CarouselSliderController _carouselController =
      CarouselSliderController();
  final _wordPressService = WordPressService.instance;
  
  List<Map<String, dynamic>> _heroImages = [];
  bool _isLoading = true;
  
  // Fallback images if WordPress fetch fails
  final List<Map<String, dynamic>> _fallbackHeroImages = [
    {
      "image":
          "https://images.unsplash.com/photo-1603234052736-3eaedbf2ae2c",
      "semanticLabel":
          "Statue of Mary holding baby Jesus in white marble against blue sky with clouds",
      "title": "Welcome to Our Community",
      "subtitle": "Serving Northeast India with Faith",
      "ctaText": "Learn More",
      "ctaRoute": "/about-screen",
    },
    {
      "image":
          "https://images.unsplash.com/photo-1618508710394-d7790589ab8a",
      "semanticLabel":
          "Gothic cathedral interior with tall arched columns and stained glass windows illuminated by natural light",
      "title": "Join Our Mission",
      "subtitle": "Empowering Youth Through Education",
      "ctaText": "Get Involved",
      "ctaRoute": "/events-screen",
    },
    {
      "image":
          "https://images.unsplash.com/photo-1679891983964-c7544b221dcf",
      "semanticLabel":
          "Open Bible with rosary beads and wooden cross on dark surface with soft lighting",
      "title": "Spiritual Growth",
      "subtitle": "Guided by Don Bosco's Vision",
      "ctaText": "Explore",
      "ctaRoute": "/history-screen",
    },
  ];

  @override
  void initState() {
    super.initState();
    _loadHeroSlides();
  }

  /// Load hero slides from WordPress
  Future<void> _loadHeroSlides() async {
    try {
      setState(() => _isLoading = true);
      
      debugPrint('Fetching hero sliders from WordPress...');
      final slidesData = await _wordPressService.fetchHeroSliders();
      debugPrint('Fetched ${slidesData.length} hero sliders');
      
      if (slidesData.isNotEmpty) {
        final slides = <Map<String, dynamic>>[];
        
        // Parse each slide with individual error handling
        for (var data in slidesData) {
          try {
            final slide = _parseHeroSlide(data);
            slides.add(slide);
            debugPrint('Parsed slide: ${slide['title']}');
          } catch (e) {
            debugPrint('Error parsing individual slide: $e');
            // Skip this slide and continue with others
          }
        }
        
        // Sort slides by order
        slides.sort((a, b) => (a['order'] as int).compareTo(b['order'] as int));
        debugPrint('Sorted ${slides.length} slides by order');
        
        if (mounted && slides.isNotEmpty) {
          setState(() {
            _heroImages = slides;
            _isLoading = false;
          });
          debugPrint('✅ Successfully loaded ${slides.length} hero slides');
        } else {
          debugPrint('No valid slides parsed, using fallback');
          _loadFallbackData();
        }
      } else {
        debugPrint('No slides found in API response, using fallback');
        _loadFallbackData();
      }
    } catch (e, stackTrace) {
      debugPrint('Error loading hero slides: $e');
      debugPrint('Stack trace: $stackTrace');
      _loadFallbackData();
    }
  }

  /// Parse hero slide data from WordPress
  Map<String, dynamic> _parseHeroSlide(Map<String, dynamic> data) {
    try {
      final acf = data['acf'] as Map<String, dynamic>? ?? {};
      
      // Get text from ACF fields with safe null handling
      final slideTitle = (acf['slide_title'] ?? '').toString().trim();
      final slideSubtitle = (acf['slide_subtitle'] ?? '').toString().trim();
      final buttonText = (acf['button_text'] ?? 'Learn More').toString().trim();
      final buttonAction = (acf['button_action'] ?? '').toString().trim();
      final slideOrder = (acf['slide_order'] is int) ? acf['slide_order'] : 0;
      
      // Get featured image URL - now directly from ACF (bypasses 401 error!)
      String imageUrl = (acf['featured_image_url'] ?? '').toString().trim();
      
      // Fallback: try to get from _embed if direct URL not available
      if (imageUrl.isEmpty) {
        try {
          imageUrl = _wordPressService.getFeaturedImageUrl(data) ?? '';
        } catch (e) {
          debugPrint('Error getting featured image from embed: $e');
        }
      }
      
      // Use placeholder if no image URL
      if (imageUrl.isEmpty) {
        imageUrl = 'https://images.unsplash.com/photo-1603234052736-3eaedbf2ae2c';
        debugPrint('No image URL found, using placeholder');
      }
      
      final result = {
        "id": data['id'] ?? 0,
        "image": imageUrl,
        "semanticLabel": (data['title']?['rendered'] ?? 'Hero slide').toString(),
        "title": slideTitle.isNotEmpty ? slideTitle : 'Welcome',
        "subtitle": slideSubtitle.isNotEmpty ? slideSubtitle : 'Salesian Province',
        "ctaText": buttonText.isNotEmpty ? buttonText : 'Learn More',
        "ctaRoute": buttonAction.isNotEmpty ? buttonAction : '/news-screen',
        "order": slideOrder,
      };
      
      debugPrint('✅ Parsed slide: "${result['title']}" with image: ${imageUrl.substring(0, 50)}...');
      return result;
    } catch (e, stackTrace) {
      debugPrint('❌ Error parsing hero slide: $e');
      debugPrint('Stack trace: $stackTrace');
      debugPrint('Data: $data');
      rethrow;
    }
  }

  /// Load fallback data if WordPress fetch fails
  void _loadFallbackData() {
    if (mounted) {
      setState(() {
        _heroImages = _fallbackHeroImages;
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final screenWidth = MediaQuery.of(context).size.width;
    // Bigger height for better visibility - 40% of screen width
    // Optimal for wide horizontal banners
    final carouselHeight = screenWidth * 0.4;

    // Show loading indicator while fetching
    if (_isLoading) {
      return SizedBox(
        height: carouselHeight,
        child: Center(
          child: CircularProgressIndicator(
            color: AppTheme.brightPurple,
          ),
        ),
      );
    }

    // Don't show widget if no images and not loading
    if (!_isLoading && _heroImages.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      children: [
        CarouselSlider.builder(
          carouselController: _carouselController,
          itemCount: _heroImages.length,
          options: CarouselOptions(
            height: carouselHeight,
            viewportFraction: 1.0, // Full screen width
            enlargeCenterPage: false, // No zoom effect needed for full width
            autoPlay: true,
            autoPlayInterval: const Duration(seconds: 5),
            autoPlayAnimationDuration: const Duration(milliseconds: 800),
            autoPlayCurve: Curves.easeInOut,
            onPageChanged: (index, reason) {
              setState(() => _currentIndex = index);
            },
          ),
          itemBuilder: (context, index, realIndex) {
            final item = _heroImages[index];
            return _buildHeroCard(context, item, theme);
          },
        ),
        const SizedBox(height: 16),
        _buildPageIndicators(),
      ],
    );
  }

  Widget _buildHeroCard(
    BuildContext context,
    Map<String, dynamic> item,
    ThemeData theme,
  ) {
    return Container(
      width: double.infinity,
      // No horizontal margin for full-width display
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
        // Dark background to make banners stand out
        color: AppTheme.cardDark,
      ),
      child: CustomImageWidget(
        imageUrl: item["image"],
        width: double.infinity,
        height: double.infinity,
        // Use contain to show full banner without cropping
        fit: BoxFit.contain,
        semanticLabel: item["title"] ?? "Hero slider image",
      ),
    );
  }

  Widget _buildPageIndicators() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        _heroImages.length,
        (index) => AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          margin: const EdgeInsets.symmetric(horizontal: 4),
          width: _currentIndex == index ? 32.0 : 8.0,
          height: 8.0,
          decoration: BoxDecoration(
            color: _currentIndex == index
                ? AppTheme.brightPurple
                : AppTheme.mediumGray.withValues(alpha: 0.5),
            borderRadius: BorderRadius.circular(4),
          ),
        ),
      ),
    );
  }
}
