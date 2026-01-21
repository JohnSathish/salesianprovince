import 'package:flutter/material.dart';

import '../../../core/app_export.dart';

/// Full-screen photo viewer with swipe and zoom functionality
class PhotoViewerWidget extends StatefulWidget {
  final List<Map<String, dynamic>> photos;
  final int initialIndex;
  final Function(int) onShare;
  final Function(int) onDownload;

  const PhotoViewerWidget({
    super.key,
    required this.photos,
    required this.initialIndex,
    required this.onShare,
    required this.onDownload,
  });

  @override
  State<PhotoViewerWidget> createState() => _PhotoViewerWidgetState();
}

class _PhotoViewerWidgetState extends State<PhotoViewerWidget> {
  late PageController _pageController;
  late int _currentIndex;
  late TransformationController _transformationController;
  bool _showControls = true;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
    _pageController = PageController(initialPage: widget.initialIndex);
    _transformationController = TransformationController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    _transformationController.dispose();
    super.dispose();
  }

  void _toggleControls() {
    setState(() {
      _showControls = !_showControls;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: Colors.black,
      body: GestureDetector(
        onVerticalDragEnd: (details) {
          if (details.primaryVelocity != null &&
              details.primaryVelocity! > 300) {
            Navigator.of(context).pop();
          }
        },
        child: Stack(
          children: [
            PageView.builder(
              controller: _pageController,
              itemCount: widget.photos.length,
              onPageChanged: (index) {
                setState(() {
                  _currentIndex = index;
                  _transformationController.value = Matrix4.identity();
                });
              },
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: _toggleControls,
                  onDoubleTap: () {
                    if (_transformationController.value.getMaxScaleOnAxis() >
                        1.0) {
                      _transformationController.value = Matrix4.identity();
                    } else {
                      _transformationController.value = Matrix4.identity()
                        ..scale(2.0);
                    }
                    setState(() {});
                  },
                  child: InteractiveViewer(
                    transformationController: _transformationController,
                    minScale: 1.0,
                    maxScale: 4.0,
                    child: Center(
                      child: CustomImageWidget(
                        imageUrl: widget.photos[index]["fullImage"] as String,
                        width: double.infinity,
                        height: double.infinity,
                        fit: BoxFit.contain,
                        semanticLabel:
                            widget.photos[index]["semanticLabel"] as String,
                      ),
                    ),
                  ),
                );
              },
            ),
            if (_showControls)
              AnimatedOpacity(
                opacity: _showControls ? 1.0 : 0.0,
                duration: const Duration(milliseconds: 200),
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.black.withValues(alpha: 0.7),
                        Colors.transparent,
                      ],
                      stops: const [0.0, 0.3],
                    ),
                  ),
                  child: SafeArea(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          IconButton(
                            onPressed: () => Navigator.of(context).pop(),
                            icon: CustomIconWidget(
                              iconName: 'close',
                              color: Colors.white,
                              size: 24,
                            ),
                          ),
                          Text(
                            '${_currentIndex + 1} / ${widget.photos.length}',
                            style: theme.textTheme.titleMedium?.copyWith(
                              color: Colors.white,
                            ),
                          ),
                          Row(
                            children: [
                              IconButton(
                                onPressed: () => widget.onShare(_currentIndex),
                                icon: CustomIconWidget(
                                  iconName: 'share',
                                  color: Colors.white,
                                  size: 24,
                                ),
                              ),
                              IconButton(
                                onPressed: () =>
                                    widget.onDownload(_currentIndex),
                                icon: CustomIconWidget(
                                  iconName: 'download',
                                  color: Colors.white,
                                  size: 24,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            if (_showControls)
              AnimatedOpacity(
                opacity: _showControls ? 1.0 : 0.0,
                duration: const Duration(milliseconds: 200),
                child: Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.bottomCenter,
                        end: Alignment.topCenter,
                        colors: [
                          Colors.black.withValues(alpha: 0.8),
                          Colors.transparent,
                        ],
                        stops: const [0.0, 1.0],
                      ),
                    ),
                    child: SafeArea(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              widget.photos[_currentIndex]["event"] as String,
                              style: theme.textTheme.titleMedium?.copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Row(
                              children: [
                                CustomIconWidget(
                                  iconName: 'calendar_today',
                                  color: Colors.white.withValues(alpha: 0.7),
                                  size: 14,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  widget.photos[_currentIndex]["fullDate"]
                                      as String,
                                  style: theme.textTheme.bodySmall?.copyWith(
                                    color: Colors.white.withValues(alpha: 0.7),
                                  ),
                                ),
                                const SizedBox(width: 16),
                                CustomIconWidget(
                                  iconName: 'location_on',
                                  color: Colors.white.withValues(alpha: 0.7),
                                  size: 14,
                                ),
                                const SizedBox(width: 4),
                                Expanded(
                                  child: Text(
                                    widget.photos[_currentIndex]["location"]
                                        as String,
                                    style: theme.textTheme.bodySmall?.copyWith(
                                      color: Colors.white.withValues(
                                        alpha: 0.7,
                                      ),
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
