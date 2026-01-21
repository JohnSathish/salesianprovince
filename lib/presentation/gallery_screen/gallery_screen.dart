import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import '../../services/wordpress_service.dart';

class GalleryScreen extends StatefulWidget {
  const GalleryScreen({super.key});

  @override
  State<GalleryScreen> createState() => _GalleryScreenState();
}

class _GalleryScreenState extends State<GalleryScreen> {
  final _wordPressService = WordPressService.instance;
  List<Map<String, dynamic>> _albums = [];
  bool _isLoading = true;
  bool _hasError = false;

  @override
  void initState() {
    super.initState();
    _loadGalleryAlbums();
  }

  Future<void> _loadGalleryAlbums() async {
    setState(() {
      _isLoading = true;
      _hasError = false;
    });

    try {
      final albums = await _wordPressService.fetchGalleryAlbums(perPage: 50);
      if (mounted) {
        setState(() {
          _albums = albums;
          _isLoading = false;
        });
      }
    } catch (e) {
      debugPrint('Error loading gallery albums: $e');
      if (mounted) {
        setState(() {
          _hasError = true;
          _isLoading = false;
        });
      }
    }
  }

  Future<void> _handleRefresh() async {
    await _loadGalleryAlbums();
  }

  void _openAlbum(Map<String, dynamic> album) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => GalleryAlbumDetailScreen(album: album),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: AppTheme.surfaceDark,
      appBar: AppBar(
        title: const Text('Gallery'),
        backgroundColor: AppTheme.cardDark,
        elevation: 0,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _hasError
              ? _buildErrorView()
              : _albums.isEmpty
                  ? _buildEmptyView()
                  : RefreshIndicator(
                      onRefresh: _handleRefresh,
                      child: GridView.builder(
                        padding: EdgeInsets.all(4.w),
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 3.w,
                          mainAxisSpacing: 3.w,
                          childAspectRatio: 0.8,
                        ),
                        itemCount: _albums.length,
                        itemBuilder: (context, index) {
                          return _buildAlbumCard(_albums[index], theme);
                        },
                      ),
                    ),
    );
  }

  Widget _buildAlbumCard(Map<String, dynamic> album, ThemeData theme) {
    final acf = album['acf'] as Map<String, dynamic>? ?? {};
    final coverImage = acf['featured_image_url'] ?? 
                       _wordPressService.getFeaturedImageUrl(album) ?? 
                       'https://via.placeholder.com/400x300?text=Gallery+Album';
    
    final title = album['title']?['rendered'] ?? 'Gallery Album';
    final imageCount = (acf['gallery_images'] as List?)?.length ?? 0;

    return GestureDetector(
      onTap: () => _openAlbum(album),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          boxShadow: AppTheme.getCardShadow(),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Stack(
            fit: StackFit.expand,
            children: [
              // Album cover image
              CustomImageWidget(
                imageUrl: coverImage,
                fit: BoxFit.cover,
              ),

              // Gradient overlay
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      Colors.black.withOpacity(0.8),
                    ],
                    stops: const [0.5, 1.0],
                  ),
                ),
              ),

              // Album info
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Padding(
                  padding: EdgeInsets.all(3.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        title,
                        style: theme.textTheme.titleMedium?.copyWith(
                          color: AppTheme.pureWhite,
                          fontWeight: FontWeight.w600,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      SizedBox(height: 0.5.h),
                      Row(
                        children: [
                          const Icon(
                            Icons.photo_library,
                            color: AppTheme.brightPurple,
                            size: 16,
                          ),
                          SizedBox(width: 1.w),
                          Text(
                            '$imageCount ${imageCount == 1 ? 'photo' : 'photos'}',
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: AppTheme.softGray,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyView() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.photo_library_outlined,
            size: 80,
            color: AppTheme.softGray.withOpacity(0.5),
          ),
          SizedBox(height: 2.h),
          Text(
            'No Gallery Albums',
            style: TextStyle(
              color: AppTheme.softGray,
              fontSize: 18.sp,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 1.h),
          Text(
            'Gallery albums will appear here',
            style: TextStyle(
              color: AppTheme.softGray.withOpacity(0.7),
              fontSize: 14.sp,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorView() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.error_outline,
            size: 80,
            color: Colors.red.withOpacity(0.5),
          ),
          SizedBox(height: 2.h),
          Text(
            'Failed to Load Gallery',
            style: TextStyle(
              color: AppTheme.softGray,
              fontSize: 18.sp,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 2.h),
          ElevatedButton(
            onPressed: _loadGalleryAlbums,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.brightPurple,
            ),
            child: const Text('Retry'),
          ),
        ],
      ),
    );
  }
}

// Gallery Album Detail Screen
class GalleryAlbumDetailScreen extends StatelessWidget {
  final Map<String, dynamic> album;

  const GalleryAlbumDetailScreen({super.key, required this.album});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final acf = album['acf'] as Map<String, dynamic>? ?? {};
    final title = album['title']?['rendered'] ?? 'Gallery Album';
    final description = album['content']?['rendered'] ?? '';
    final imageUrls = (acf['gallery_images'] as List?)?.cast<String>() ?? [];

    return Scaffold(
      backgroundColor: AppTheme.surfaceDark,
      appBar: AppBar(
        title: Text(title),
        backgroundColor: AppTheme.cardDark,
        elevation: 0,
      ),
      body: Column(
        children: [
          // Album description (if any)
          if (description.isNotEmpty)
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(4.w),
              color: AppTheme.cardDark,
              child: Text(
                WordPressService.instance.stripHtmlTags(description),
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: AppTheme.softGray,
                ),
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
              ),
            ),

          // Photo grid
          Expanded(
            child: imageUrls.isEmpty
                ? Center(
                    child: Text(
                      'No photos in this album',
                      style: TextStyle(color: AppTheme.softGray),
                    ),
                  )
                : GridView.builder(
                    padding: EdgeInsets.all(2.w),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      crossAxisSpacing: 2.w,
                      mainAxisSpacing: 2.w,
                    ),
                    itemCount: imageUrls.length,
                    itemBuilder: (context, index) {
                      return GestureDetector(
                        onTap: () {
                          _openPhotoViewer(context, imageUrls, index);
                        },
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: CustomImageWidget(
                            imageUrl: imageUrls[index],
                            fit: BoxFit.cover,
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  void _openPhotoViewer(
    BuildContext context,
    List<String> imageUrls,
    int initialIndex,
  ) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => PhotoViewerScreen(
          imageUrls: imageUrls,
          initialIndex: initialIndex,
        ),
      ),
    );
  }
}

// Photo Viewer Screen with swipe
class PhotoViewerScreen extends StatefulWidget {
  final List<String> imageUrls;
  final int initialIndex;

  const PhotoViewerScreen({
    super.key,
    required this.imageUrls,
    this.initialIndex = 0,
  });

  @override
  State<PhotoViewerScreen> createState() => _PhotoViewerScreenState();
}

class _PhotoViewerScreenState extends State<PhotoViewerScreen> {
  late PageController _pageController;
  late int _currentIndex;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
    _pageController = PageController(initialPage: widget.initialIndex);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: Text('${_currentIndex + 1} / ${widget.imageUrls.length}'),
        backgroundColor: Colors.black,
        elevation: 0,
      ),
      body: PageView.builder(
        controller: _pageController,
        itemCount: widget.imageUrls.length,
        onPageChanged: (index) {
          setState(() => _currentIndex = index);
        },
        itemBuilder: (context, index) {
          return InteractiveViewer(
            minScale: 0.5,
            maxScale: 4.0,
            child: Center(
              child: CustomImageWidget(
                imageUrl: widget.imageUrls[index],
                fit: BoxFit.contain,
              ),
            ),
          );
        },
      ),
    );
  }
}
