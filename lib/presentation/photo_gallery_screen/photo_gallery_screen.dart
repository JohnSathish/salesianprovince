import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

import '../../core/app_export.dart';
import '../../widgets/custom_icon_widget.dart';
import './widgets/album_chip_widget.dart';
import './widgets/multi_select_action_bar_widget.dart';
import './widgets/photo_grid_item_widget.dart';
import './widgets/photo_viewer_widget.dart';
import './widgets/search_bar_widget.dart';

class PhotoGalleryScreen extends StatefulWidget {
  const PhotoGalleryScreen({super.key});

  @override
  State<PhotoGalleryScreen> createState() => _PhotoGalleryScreenState();
}

class _PhotoGalleryScreenState extends State<PhotoGalleryScreen> {
  final TextEditingController _searchController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  String _selectedAlbum = 'All Photos';
  bool _isMultiSelectMode = false;
  final Set<int> _selectedPhotoIndices = {};
  final List<String> _recentSearches = ['Christmas 2025', 'Youth Camp', 'Guwahati'];
  bool _isLoading = false;
  List<Map<String, dynamic>> _displayedPhotos = [];

  final List<Map<String, dynamic>> _albums = [
    {"name": "All Photos", "count": 48},
    {"name": "Events", "count": 24},
    {"name": "Community", "count": 15},
    {"name": "Youth Programs", "count": 9},
  ];

  final List<Map<String, dynamic>> _allPhotos = [
    {
      "id": 1,
      "thumbnail":
          "https://img.rocket.new/generatedImages/rocket_gen_img_1dfb53d93-1768930930186.png",
      "fullImage":
          "https://img.rocket.new/generatedImages/rocket_gen_img_1dfb53d93-1768930930186.png",
      "semanticLabel":
          "Group of young people gathered in a church hall during a youth program, with religious decorations visible in the background",
      "event": "Youth Christmas Celebration 2025",
      "location": "Don Bosco School, Guwahati",
      "date": "25 Dec",
      "fullDate": "25 December 2025",
      "album": "Events",
    },
    {
      "id": 2,
      "thumbnail":
          "https://images.unsplash.com/photo-1692355672922-a04e002a6de1",
      "fullImage":
          "https://images.unsplash.com/photo-1692355672922-a04e002a6de1",
      "semanticLabel":
          "Catholic priest in white vestments celebrating mass at an altar with candles and religious symbols",
      "event": "Sunday Mass",
      "location": "Provincial House Chapel",
      "date": "15 Dec",
      "fullDate": "15 December 2025",
      "album": "Community",
    },
    {
      "id": 3,
      "thumbnail":
          "https://img.rocket.new/generatedImages/rocket_gen_img_1abd14554-1767466695012.png",
      "fullImage":
          "https://img.rocket.new/generatedImages/rocket_gen_img_1abd14554-1767466695012.png",
      "semanticLabel":
          "Students participating in outdoor sports activities on a green field with mountains in the background",
      "event": "Sports Day 2025",
      "location": "Don Bosco High School",
      "date": "10 Dec",
      "fullDate": "10 December 2025",
      "album": "Youth Programs",
    },
    {
      "id": 4,
      "thumbnail":
          "https://img.rocket.new/generatedImages/rocket_gen_img_17c9c5ac0-1768930944948.png",
      "fullImage":
          "https://img.rocket.new/generatedImages/rocket_gen_img_17c9c5ac0-1768930944948.png",
      "semanticLabel":
          "Religious brothers in traditional Salesian attire gathered for a community meeting in a conference room",
      "event": "Provincial Assembly",
      "location": "Provincial House, Guwahati",
      "date": "5 Dec",
      "fullDate": "5 December 2025",
      "album": "Community",
    },
    {
      "id": 5,
      "thumbnail":
          "https://images.unsplash.com/photo-1665567031505-49c536110178",
      "fullImage":
          "https://images.unsplash.com/photo-1665567031505-49c536110178",
      "semanticLabel":
          "University students in graduation gowns and caps celebrating their graduation ceremony outdoors",
      "event": "Graduation Ceremony",
      "location": "Don Bosco College",
      "date": "1 Dec",
      "fullDate": "1 December 2025",
      "album": "Events",
    },
    {
      "id": 6,
      "thumbnail":
          "https://img.rocket.new/generatedImages/rocket_gen_img_1b733f700-1768930930734.png",
      "fullImage":
          "https://img.rocket.new/generatedImages/rocket_gen_img_1b733f700-1768930930734.png",
      "semanticLabel":
          "Children participating in a religious education class with a teacher showing them religious books",
      "event": "Catechism Class",
      "location": "Parish Center",
      "date": "28 Nov",
      "fullDate": "28 November 2025",
      "album": "Youth Programs",
    },
    {
      "id": 7,
      "thumbnail":
          "https://img.rocket.new/generatedImages/rocket_gen_img_1b9aa2961-1767665836432.png",
      "fullImage":
          "https://img.rocket.new/generatedImages/rocket_gen_img_1b9aa2961-1767665836432.png",
      "semanticLabel":
          "Volunteers serving food to community members at a charity event in a large hall",
      "event": "Community Service Day",
      "location": "Don Bosco Social Center",
      "date": "20 Nov",
      "fullDate": "20 November 2025",
      "album": "Community",
    },
    {
      "id": 8,
      "thumbnail":
          "https://img.rocket.new/generatedImages/rocket_gen_img_1d6f0af7d-1766836024773.png",
      "fullImage":
          "https://img.rocket.new/generatedImages/rocket_gen_img_1d6f0af7d-1766836024773.png",
      "semanticLabel":
          "Group of people working together on computers in a modern training room during a workshop",
      "event": "Digital Literacy Workshop",
      "location": "Don Bosco Tech Center",
      "date": "15 Nov",
      "fullDate": "15 November 2025",
      "album": "Youth Programs",
    },
    {
      "id": 9,
      "thumbnail":
          "https://images.unsplash.com/photo-1480449806965-eb8eabee75ac",
      "fullImage":
          "https://images.unsplash.com/photo-1480449806965-eb8eabee75ac",
      "semanticLabel":
          "Musicians performing with guitars and drums during a religious music concert in a church",
      "event": "Music Ministry Concert",
      "location": "Cathedral Church",
      "date": "10 Nov",
      "fullDate": "10 November 2025",
      "album": "Events",
    },
    {
      "id": 10,
      "thumbnail":
          "https://images.unsplash.com/photo-1674548215949-89d93c78024f",
      "fullImage":
          "https://images.unsplash.com/photo-1674548215949-89d93c78024f",
      "semanticLabel":
          "Students sitting in a classroom listening attentively to a teacher during a religious education session",
      "event": "Theology Lecture",
      "location": "Don Bosco Institute",
      "date": "5 Nov",
      "fullDate": "5 November 2025",
      "album": "Community",
    },
    {
      "id": 11,
      "thumbnail":
          "https://img.rocket.new/generatedImages/rocket_gen_img_195778f40-1768930929660.png",
      "fullImage":
          "https://img.rocket.new/generatedImages/rocket_gen_img_195778f40-1768930929660.png",
      "semanticLabel":
          "People hiking together on a mountain trail during a spiritual retreat in nature",
      "event": "Spiritual Retreat",
      "location": "Shillong Hills",
      "date": "1 Nov",
      "fullDate": "1 November 2025",
      "album": "Events",
    },
    {
      "id": 12,
      "thumbnail":
          "https://images.unsplash.com/photo-1622223373271-d05f35f30383",
      "fullImage":
          "https://images.unsplash.com/photo-1622223373271-d05f35f30383",
      "semanticLabel":
          "Children playing soccer on a grass field during a youth sports program",
      "event": "Youth Soccer Tournament",
      "location": "Don Bosco Sports Complex",
      "date": "25 Oct",
      "fullDate": "25 October 2025",
      "album": "Youth Programs",
    },
  ];

  @override
  void initState() {
    super.initState();
    _displayedPhotos = List.from(_allPhotos);
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _searchController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      _loadMorePhotos();
    }
  }

  Future<void> _loadMorePhotos() async {
    if (_isLoading) return;

    setState(() {
      _isLoading = true;
    });

    await Future.delayed(const Duration(seconds: 1));

    setState(() {
      _isLoading = false;
    });
  }

  Future<void> _refreshPhotos() async {
    await Future.delayed(const Duration(seconds: 1));
    setState(() {
      _displayedPhotos = List.from(_allPhotos);
    });
    Fluttertoast.showToast(
      msg: "Photos refreshed",
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
    );
  }

  void _filterByAlbum(String albumName) {
    setState(() {
      _selectedAlbum = albumName;
      if (albumName == 'All Photos') {
        _displayedPhotos = List.from(_allPhotos);
      } else {
        _displayedPhotos = _allPhotos
            .where((photo) => photo["album"] == albumName)
            .toList();
      }
    });
  }

  void _onSearchChanged(String query) {
    if (query.isEmpty) {
      setState(() {
        _displayedPhotos = _selectedAlbum == 'All Photos'
            ? List.from(_allPhotos)
            : _allPhotos
                  .where((photo) => photo["album"] == _selectedAlbum)
                  .toList();
      });
      return;
    }

    setState(() {
      _displayedPhotos = _allPhotos.where((photo) {
        final matchesAlbum =
            _selectedAlbum == 'All Photos' || photo["album"] == _selectedAlbum;
        final matchesSearch =
            (photo["event"] as String).toLowerCase().contains(
              query.toLowerCase(),
            ) ||
            (photo["location"] as String).toLowerCase().contains(
              query.toLowerCase(),
            ) ||
            (photo["fullDate"] as String).toLowerCase().contains(
              query.toLowerCase(),
            );
        return matchesAlbum && matchesSearch;
      }).toList();
    });
  }

  void _clearSearch() {
    _searchController.clear();
    _onSearchChanged('');
  }

  void _onRecentSearchTap(String search) {
    _searchController.text = search;
    _onSearchChanged(search);
  }

  void _onPhotoTap(int index) {
    if (_isMultiSelectMode) {
      setState(() {
        _selectedPhotoIndices.contains(index)
            ? _selectedPhotoIndices.remove(index)
            : _selectedPhotoIndices.add(index);

        if (_selectedPhotoIndices.isEmpty) {
          _isMultiSelectMode = false;
        }
      });
    } else {
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (context) => PhotoViewerWidget(
            photos: _displayedPhotos,
            initialIndex: index,
            onShare: _sharePhoto,
            onDownload: _downloadPhoto,
          ),
        ),
      );
    }
  }

  void _onPhotoLongPress(int index) {
    setState(() {
      _isMultiSelectMode = true;
      _selectedPhotoIndices.add(index);
    });
  }

  void _cancelMultiSelect() {
    setState(() {
      _isMultiSelectMode = false;
      _selectedPhotoIndices.clear();
    });
  }

  void _sharePhoto(int index) {
    Fluttertoast.showToast(
      msg: "Sharing photo...",
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
    );
  }

  void _downloadPhoto(int index) {
    Fluttertoast.showToast(
      msg: "Downloading photo...",
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
    );
  }

  void _shareSelectedPhotos() {
    Fluttertoast.showToast(
      msg: "Sharing ${_selectedPhotoIndices.length} photos...",
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
    );
    _cancelMultiSelect();
  }

  void _downloadSelectedPhotos() {
    Fluttertoast.showToast(
      msg: "Downloading ${_selectedPhotoIndices.length} photos...",
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
    );
    _cancelMultiSelect();
  }

  void _favoriteSelectedPhotos() {
    Fluttertoast.showToast(
      msg: "Added ${_selectedPhotoIndices.length} photos to favorites",
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
    );
    _cancelMultiSelect();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: Stack(
        children: [
          Column(
            children: [
              Container(
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xFF1a1a2e), Color(0xFF16213e)],
                  ),
                ),
                child: SafeArea(
                  bottom: false,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            IconButton(
                              onPressed: () => Navigator.of(context).pop(),
                              icon: CustomIconWidget(
                                iconName: 'arrow_back',
                                color: Colors.white,
                                size: 24,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              'Photo Gallery',
                              style: theme.textTheme.headlineSmall?.copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        SearchBarWidget(
                          controller: _searchController,
                          onChanged: _onSearchChanged,
                          onClear: _clearSearch,
                          recentSearches: _recentSearches,
                          onRecentSearchTap: _onRecentSearchTap,
                        ),
                        const SizedBox(height: 16),
                        SizedBox(
                          height: 36,
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount: _albums.length,
                            itemBuilder: (context, index) {
                              final album = _albums[index];
                              return AlbumChipWidget(
                                albumName: album["name"] as String,
                                photoCount: album["count"] as int,
                                isSelected: _selectedAlbum == album["name"],
                                onTap: () =>
                                    _filterByAlbum(album["name"] as String),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Expanded(
                child: RefreshIndicator(
                  onRefresh: _refreshPhotos,
                  color: theme.colorScheme.primary,
                  child: _displayedPhotos.isEmpty
                      ? Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              CustomIconWidget(
                                iconName: 'photo_library',
                                color: theme.colorScheme.onSurface.withValues(
                                  alpha: 0.3,
                                ),
                                size: 64,
                              ),
                              const SizedBox(height: 16),
                              Text(
                                'No photos found',
                                style: theme.textTheme.titleMedium?.copyWith(
                                  color: theme.colorScheme.onSurface.withValues(
                                    alpha: 0.6,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        )
                      : GridView.builder(
                          controller: _scrollController,
                          padding: const EdgeInsets.all(8),
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 3,
                                crossAxisSpacing: 4,
                                mainAxisSpacing: 4,
                                childAspectRatio: 1,
                              ),
                          itemCount:
                              _displayedPhotos.length + (_isLoading ? 6 : 0),
                          itemBuilder: (context, index) {
                            if (index >= _displayedPhotos.length) {
                              return Container(
                                decoration: BoxDecoration(
                                  color: theme.colorScheme.surface,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Center(
                                  child: SizedBox(
                                    width: 24,
                                    height: 24,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      valueColor: AlwaysStoppedAnimation<Color>(
                                        theme.colorScheme.primary,
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            }

                            return PhotoGridItemWidget(
                              photo: _displayedPhotos[index],
                              isSelected: _selectedPhotoIndices.contains(index),
                              onTap: () => _onPhotoTap(index),
                              onLongPress: () => _onPhotoLongPress(index),
                            );
                          },
                        ),
                ),
              ),
            ],
          ),
          if (_isMultiSelectMode)
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: MultiSelectActionBarWidget(
                selectedCount: _selectedPhotoIndices.length,
                onCancel: _cancelMultiSelect,
                onShare: _shareSelectedPhotos,
                onDownload: _downloadSelectedPhotos,
                onFavorite: _favoriteSelectedPhotos,
              ),
            ),
        ],
      ),
    );
  }
}
