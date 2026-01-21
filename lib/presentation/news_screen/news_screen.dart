import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import '../../widgets/custom_icon_widget.dart';
import '../../services/wordpress_service.dart';
import '../../models/wordpress_post.dart';
import './widgets/category_filter_chip_widget.dart';
import './widgets/news_card_widget.dart';
import './widgets/search_bar_widget.dart';

/// News Screen - Comprehensive news browsing with search and filtering
/// Implements tab bar navigation structure with News tab active
class NewsScreen extends StatefulWidget {
  const NewsScreen({super.key});

  @override
  State<NewsScreen> createState() => _NewsScreenState();
}

class _NewsScreenState extends State<NewsScreen> {
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();
  final _wordPressService = WordPressService.instance;

  final List<String> _selectedCategories = [];
  String _searchQuery = '';
  bool _isLoading = false;
  bool _isLoadingMore = false;
  int _currentPage = 1;
  bool _hasMoreData = true;

  // Store fetched news articles
  List<Map<String, dynamic>> _allNewsArticles = [];

  List<Map<String, dynamic>> _filteredArticles = [];

  final List<String> _allCategories = [
    "Events",
    "Education",
    "Community",
    "Announcements",
    "Youth",
    "Spiritual",
    "Vocations",
  ];

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    _loadInitialNews();
  }

  /// Load initial news from WordPress
  Future<void> _loadInitialNews() async {
    await _loadNewsFromWordPress(page: 1, isRefresh: true);
  }

  /// Load news from WordPress API
  Future<void> _loadNewsFromWordPress({
    required int page,
    bool isRefresh = false,
  }) async {
    try {
      if (isRefresh) {
        setState(() {
          _isLoading = true;
          _currentPage = 1;
        });
      }

      debugPrint('Fetching news from WordPress - Page: $page, Per Page: 10');
      
      final postsData = await _wordPressService.fetchPosts(
        page: page,
        perPage: 10,
        search: _searchQuery.isNotEmpty ? _searchQuery : null,
      );

      debugPrint('Fetched ${postsData.length} posts from WordPress');

      if (postsData.isNotEmpty) {
        final posts = postsData
            .map((data) {
              try {
                return WordPressPost.fromJson(data).toMap();
              } catch (e) {
                debugPrint('Error parsing post: $e');
                debugPrint('Post data: $data');
                return null;
              }
            })
            .where((post) => post != null)
            .cast<Map<String, dynamic>>()
            .toList();

        debugPrint('Successfully parsed ${posts.length} posts');

        if (mounted) {
          setState(() {
            if (isRefresh) {
              _allNewsArticles = posts;
            } else {
              _allNewsArticles.addAll(posts);
            }
            _filteredArticles = List.from(_allNewsArticles);
            _isLoading = false;
            _hasMoreData = postsData.length >= 10;
          });
          
          debugPrint('News articles updated - Total: ${_allNewsArticles.length}');
        }
      } else {
        debugPrint('No posts returned from WordPress');
        if (mounted) {
          setState(() {
            if (isRefresh) {
              _allNewsArticles = [];
              _filteredArticles = [];
            }
            _isLoading = false;
            _hasMoreData = false;
          });
        }
      }
    } catch (e, stackTrace) {
      debugPrint('❌ Error loading news: $e');
      debugPrint('Stack trace: $stackTrace');
      if (mounted) {
        setState(() {
          _isLoading = false;
          _hasMoreData = false;
        });
        
        // Show error to user
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to load news: ${e.toString()}'),
            backgroundColor: Colors.red,
            duration: const Duration(seconds: 3),
            action: SnackBarAction(
              label: 'Retry',
              onPressed: () => _loadNewsFromWordPress(page: 1, isRefresh: true),
              textColor: Colors.white,
            ),
          ),
        );
      }
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      _loadMoreArticles();
    }
  }

  Future<void> _loadMoreArticles() async {
    if (_isLoadingMore || !_hasMoreData) return;

    setState(() => _isLoadingMore = true);

    _currentPage++;
    await _loadNewsFromWordPress(page: _currentPage);

    setState(() => _isLoadingMore = false);
  }

  Future<void> _refreshNews() async {
    _currentPage = 1;
    await _loadNewsFromWordPress(page: 1, isRefresh: true);
  }

  void _filterArticles() {
    setState(() {
      _filteredArticles = _allNewsArticles.where((article) {
        final matchesSearch = _searchQuery.isEmpty
            ? true
            : (article["title"] as String).toLowerCase().contains(
                _searchQuery.toLowerCase(),
              )
            ? true
            : (article["excerpt"] as String).toLowerCase().contains(
                _searchQuery.toLowerCase(),
              );

        final matchesCategory = _selectedCategories.isEmpty
            ? true
            : _selectedCategories.contains(article["category"]);

        return matchesSearch && matchesCategory;
      }).toList();
    });
  }

  void _onSearchChanged(String query) {
    setState(() => _searchQuery = query);
    
    // Debounce search - reload from WordPress after user stops typing
    Future.delayed(const Duration(milliseconds: 500), () {
      if (_searchQuery == query) {
        _loadNewsFromWordPress(page: 1, isRefresh: true);
      }
    });
  }

  void _toggleCategory(String category) {
    setState(() {
      _selectedCategories.contains(category)
          ? _selectedCategories.remove(category)
          : _selectedCategories.add(category);
    });
    _filterArticles();
  }

  void _clearFilters() {
    setState(() {
      _selectedCategories.clear();
      _searchQuery = '';
      _searchController.clear();
    });
    _filterArticles();
  }

  void _onArticleTap(Map<String, dynamic> article) {
    Navigator.of(
      context,
      rootNavigator: true,
    ).pushNamed('/article-detail-screen', arguments: article);
  }

  void _onBookmark(Map<String, dynamic> article) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Article bookmarked: ${article["title"]}'),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _onShare(Map<String, dynamic> article) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Sharing: ${article["title"]}'),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      children: [
        Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [theme.colorScheme.primary, theme.colorScheme.secondary],
            ),
          ),
          child: SafeArea(
            bottom: false,
            child: Column(
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
                  child: Row(
                    children: [
                      Text(
                        'News & Updates',
                        style: theme.textTheme.headlineSmall?.copyWith(
                          color: theme.colorScheme.onPrimary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const Spacer(),
                      IconButton(
                        icon: CustomIconWidget(
                          iconName: 'filter_list',
                          color: theme.colorScheme.onPrimary,
                          size: 24,
                        ),
                        onPressed: () {},
                        tooltip: 'Filter options',
                      ),
                    ],
                  ),
                ),
                SearchBarWidget(
                  controller: _searchController,
                  onChanged: _onSearchChanged,
                  hintText: 'Search news articles...',
                ),
                SizedBox(height: 1.h),
                _selectedCategories.isNotEmpty
                    ? Container(
                        height: 5.h,
                        padding: EdgeInsets.symmetric(horizontal: 4.w),
                        child: Row(
                          children: [
                            Expanded(
                              child: ListView.separated(
                                scrollDirection: Axis.horizontal,
                                itemCount: _selectedCategories.length,
                                separatorBuilder: (context, index) =>
                                    SizedBox(width: 2.w),
                                itemBuilder: (context, index) {
                                  return CategoryFilterChipWidget(
                                    label: _selectedCategories[index],
                                    isSelected: true,
                                    onTap: () => _toggleCategory(
                                      _selectedCategories[index],
                                    ),
                                  );
                                },
                              ),
                            ),
                            SizedBox(width: 2.w),
                            TextButton(
                              onPressed: _clearFilters,
                              child: Text(
                                'Clear All',
                                style: theme.textTheme.labelMedium?.copyWith(
                                  color: theme.colorScheme.onPrimary,
                                ),
                              ),
                            ),
                          ],
                        ),
                      )
                    : const SizedBox.shrink(),
                SizedBox(height: 1.h),
                Container(
                  height: 5.h,
                  padding: EdgeInsets.symmetric(horizontal: 4.w),
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: _allCategories.length,
                    separatorBuilder: (context, index) => SizedBox(width: 2.w),
                    itemBuilder: (context, index) {
                      final category = _allCategories[index];
                      final isSelected = _selectedCategories.contains(category);
                      return CategoryFilterChipWidget(
                        label: category,
                        isSelected: isSelected,
                        onTap: () => _toggleCategory(category),
                      );
                    },
                  ),
                ),
                SizedBox(height: 2.h),
              ],
            ),
          ),
        ),
        Expanded(
          child: _filteredArticles.isEmpty
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CustomIconWidget(
                        iconName: 'article',
                        size: 64,
                        color: theme.colorScheme.onSurface.withValues(
                          alpha: 0.3,
                        ),
                      ),
                      SizedBox(height: 2.h),
                      Text(
                        'No articles found',
                        style: theme.textTheme.titleLarge?.copyWith(
                          color: theme.colorScheme.onSurface.withValues(
                            alpha: 0.6,
                          ),
                        ),
                      ),
                      SizedBox(height: 1.h),
                      Text(
                        'Try adjusting your search or filters',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.onSurface.withValues(
                            alpha: 0.4,
                          ),
                        ),
                      ),
                      SizedBox(height: 3.h),
                      ElevatedButton(
                        onPressed: _clearFilters,
                        child: const Text('Clear Filters'),
                      ),
                    ],
                  ),
                )
              : RefreshIndicator(
                  onRefresh: _refreshNews,
                  color: theme.colorScheme.primary,
                  child: ListView.separated(
                    controller: _scrollController,
                    padding: EdgeInsets.symmetric(
                      horizontal: 4.w,
                      vertical: 2.h,
                    ),
                    itemCount:
                        _filteredArticles.length + (_isLoadingMore ? 1 : 0),
                    separatorBuilder: (context, index) => SizedBox(height: 2.h),
                    itemBuilder: (context, index) {
                      if (index >= _filteredArticles.length) {
                        return Center(
                          child: Padding(
                            padding: EdgeInsets.symmetric(vertical: 2.h),
                            child: CircularProgressIndicator(
                              color: theme.colorScheme.primary,
                            ),
                          ),
                        );
                      }

                      final article = _filteredArticles[index];
                      return NewsCardWidget(
                        article: article,
                        onTap: () => _onArticleTap(article),
                        onBookmark: () => _onBookmark(article),
                        onShare: () => _onShare(article),
                      );
                    },
                  ),
                ),
        ),
      ],
    );
  }
}
