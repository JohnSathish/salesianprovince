import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import '../../widgets/custom_icon_widget.dart';
import './widgets/article_content_widget.dart';
import './widgets/article_header_widget.dart';
import './widgets/article_toolbar_widget.dart';
import './widgets/related_articles_widget.dart';

class ArticleDetailScreen extends StatefulWidget {
  const ArticleDetailScreen({super.key});

  @override
  State<ArticleDetailScreen> createState() => _ArticleDetailScreenState();
}

class _ArticleDetailScreenState extends State<ArticleDetailScreen> {
  final ScrollController _scrollController = ScrollController();
  bool _isBookmarked = false;
  double _fontSize = 16.0;
  double _readingProgress = 0.0;
  bool _showTitle = false;

  // Article data - will be loaded from route arguments
  Map<String, dynamic>? _currentArticle;

  final List<Map<String, dynamic>> _relatedArticles = [
    {
      "id": 2,
      "title": "Don Bosco's Preventive System in Modern Education",
      "category": "Education",
      "date": "12/01/2026",
      "readTime": 4,
      "image":
          "https://images.unsplash.com/photo-1693810465344-886c367f9c3a",
      "imageSemanticLabel":
          "Historic black and white photograph of Don Bosco surrounded by young boys in 19th century clothing in a courtyard",
    },
    {
      "id": 3,
      "title": "Celebrating 50 Years of Salesian Presence in Guwahati",
      "category": "History",
      "date": "10/01/2026",
      "readTime": 6,
      "image":
          "https://images.unsplash.com/photo-1700529491115-393d538c0a45",
      "imageSemanticLabel":
          "Aerial view of a large Catholic church with white walls and red roof surrounded by green trees and buildings in Guwahati",
    },
    {
      "id": 4,
      "title": "Technical Education: Building Skills for Tomorrow",
      "category": "Education",
      "date": "08/01/2026",
      "readTime": 5,
      "image":
          "https://img.rocket.new/generatedImages/rocket_gen_img_1d5d1e690-1764705515358.png",
      "imageSemanticLabel":
          "Young students working with electronic components and circuit boards in a modern technical training workshop",
    },
  ];

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_currentArticle == null) {
      // Load article from route arguments
      final args = ModalRoute.of(context)?.settings.arguments;
      debugPrint('📰 ArticleDetailScreen received args: ${args?.runtimeType}');
      
      if (args is Map<String, dynamic>) {
        setState(() {
          _currentArticle = args;
        });
        debugPrint('✅ Article loaded: ${_currentArticle?['title']}');
      } else {
        debugPrint('⚠️ No article data received, using fallback');
        // Fallback mock data
        _currentArticle = {
          "id": 0,
          "title": "Article Not Found",
          "content": "The article could not be loaded.",
          "excerpt": "",
          "author": "Unknown",
          "date": DateTime.now().toIso8601String(),
          "featuredImage": "",
        };
      }
    }
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;

    final scrollOffset = _scrollController.offset;
    final maxScroll = _scrollController.position.maxScrollExtent;

    // Update reading progress
    setState(() {
      _readingProgress = (scrollOffset / maxScroll).clamp(0.0, 1.0);
      _showTitle = scrollOffset > 200;
    });
  }

  void _toggleBookmark() {
    setState(() {
      _isBookmarked = !_isBookmarked;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          _isBookmarked ? 'Article bookmarked' : 'Bookmark removed',
          style: const TextStyle(color: Colors.white),
        ),
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _increaseFontSize() {
    if (_fontSize < 22.0) {
      setState(() {
        _fontSize += 2.0;
      });
    }
  }

  void _decreaseFontSize() {
    if (_fontSize > 12.0) {
      setState(() {
        _fontSize -= 2.0;
      });
    }
  }

  Future<void> _shareArticle() async {
    try {
      final title = _currentArticle?['title']?.toString() ?? 'Article';
      final link = _currentArticle?['link']?.toString() ?? '';
      await Share.share(
        '$title\n\n${link.isNotEmpty ? link : "Read more in the Salesian Province app."}',
        subject: title,
      );
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Unable to share article'),
            duration: Duration(seconds: 2),
          ),
        );
      }
    }
  }

  Future<void> _refreshArticle() async {
    await Future.delayed(const Duration(seconds: 1));
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Article updated'),
          duration: Duration(seconds: 2),
        ),
      );
    }
  }

  void _navigateToRelatedArticle(Map<String, dynamic> article) {
    Navigator.of(
      context,
      rootNavigator: true,
    ).pushNamed('/article-detail-screen');
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    // Show loading while article data is being fetched
    if (_currentArticle == null) {
      return Scaffold(
        backgroundColor: AppTheme.surfaceDark,
        body: const Center(
          child: CircularProgressIndicator(color: AppTheme.brightPurple),
        ),
      );
    }

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: _showTitle
            ? theme.appBarTheme.backgroundColor?.withValues(alpha: 0.95)
            : Colors.transparent,
        elevation: _showTitle ? 4 : 0,
        leading: IconButton(
          icon: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: _showTitle
                  ? Colors.transparent
                  : Colors.black.withValues(alpha: 0.5),
              shape: BoxShape.circle,
            ),
            child: CustomIconWidget(
              iconName: 'arrow_back',
              color: Colors.white,
              size: 24,
            ),
          ),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: _showTitle
            ? Text(
                _currentArticle!['title']?.toString() ?? 'Article',
                style: theme.textTheme.titleMedium?.copyWith(
                  color: theme.appBarTheme.foregroundColor,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              )
            : null,
        actions: [
          IconButton(
            icon: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: _showTitle
                    ? Colors.transparent
                    : Colors.black.withValues(alpha: 0.5),
                shape: BoxShape.circle,
              ),
              child: CustomIconWidget(
                iconName: 'share',
                color: Colors.white,
                size: 24,
              ),
            ),
            onPressed: _shareArticle,
          ),
          SizedBox(width: 2.w),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _refreshArticle,
        child: CustomScrollView(
          controller: _scrollController,
          slivers: [
            // Article header with hero image
            SliverToBoxAdapter(
              child: ArticleHeaderWidget(
                article: _currentArticle!,
                scrollController: _scrollController,
              ),
            ),

            // Article content
            SliverToBoxAdapter(
              child: ArticleContentWidget(
                article: _currentArticle!,
                fontSize: _fontSize,
              ),
            ),

            // Related articles
            SliverToBoxAdapter(
              child: RelatedArticlesWidget(
                relatedArticles: _relatedArticles,
                onArticleTap: _navigateToRelatedArticle,
              ),
            ),

            // Bottom spacing for toolbar
            SliverToBoxAdapter(child: SizedBox(height: 10.h)),
          ],
        ),
      ),
      bottomNavigationBar: ArticleToolbarWidget(
        isBookmarked: _isBookmarked,
        fontSize: _fontSize,
        readingProgress: _readingProgress,
        onBookmarkToggle: _toggleBookmark,
        onFontSizeIncrease: _increaseFontSize,
        onFontSizeDecrease: _decreaseFontSize,
      ),
      floatingActionButton: _readingProgress < 0.95
          ? FloatingActionButton(
              onPressed: _shareArticle,
              backgroundColor: theme.colorScheme.primary,
              child: CustomIconWidget(
                iconName: 'share',
                color: theme.colorScheme.onPrimary,
                size: 24,
              ),
            )
          : null,
    );
  }
}
