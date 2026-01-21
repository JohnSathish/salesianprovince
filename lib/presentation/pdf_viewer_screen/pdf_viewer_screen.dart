import 'dart:io' if (dart.library.io) 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:sizer/sizer.dart';
import 'package:universal_html/html.dart' as html;

import '../../core/app_export.dart';
import '../../widgets/custom_icon_widget.dart';
import './widgets/pdf_search_widget.dart';
import './widgets/pdf_thumbnail_widget.dart';
import './widgets/pdf_toolbar_widget.dart';

/// PDF Viewer Screen provides comprehensive document viewing with mobile-optimized reading experience.
/// Supports pinch-to-zoom, page navigation, search, bookmarks, and sharing functionality.
class PdfViewerScreen extends StatefulWidget {
  final String? pdfUrl;
  final String? pdfPath;
  final String documentTitle;

  const PdfViewerScreen({
    super.key,
    this.pdfUrl,
    this.pdfPath,
    this.documentTitle = 'Document',
  });

  @override
  State<PdfViewerScreen> createState() => _PdfViewerScreenState();
}

class _PdfViewerScreenState extends State<PdfViewerScreen> {
  PDFViewController? _pdfViewController;
  int _currentPage = 0;
  int _totalPages = 0;
  bool _isLoading = true;
  bool _isError = false;
  String? _localPath;
  double _currentZoom = 1.0;
  bool _showThumbnails = false;
  bool _showSearch = false;
  String _searchQuery = '';
  List<int> _searchResults = [];
  int _currentSearchIndex = 0;
  final Set<int> _bookmarkedPages = {};
  bool _isDownloading = false;
  double _downloadProgress = 0.0;

  @override
  void initState() {
    super.initState();
    _initializePdf();
  }

  Future<void> _initializePdf() async {
    try {
      setState(() {
        _isLoading = true;
        _isError = false;
      });

      if (widget.pdfPath != null) {
        setState(() {
          _localPath = widget.pdfPath;
          _isLoading = false;
        });
      } else if (widget.pdfUrl != null) {
        await _downloadPdf(widget.pdfUrl!);
      } else {
        setState(() {
          _isError = true;
          _isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        _isError = true;
        _isLoading = false;
      });
    }
  }

  Future<void> _downloadPdf(String url) async {
    try {
      if (kIsWeb) {
        setState(() {
          _localPath = url;
          _isLoading = false;
        });
        return;
      }

      debugPrint('Downloading PDF from: $url');
      setState(() => _isDownloading = true);

      final directory = await getTemporaryDirectory();
      final fileName = 'temp_${DateTime.now().millisecondsSinceEpoch}.pdf';
      final filePath = '${directory.path}/$fileName';

      // Use Dio to download the file
      try {
        final dio = Dio();
        await dio.download(
          url,
          filePath,
          onReceiveProgress: (received, total) {
            if (total != -1 && mounted) {
              setState(() {
                _downloadProgress = received / total;
              });
            }
          },
        );

        debugPrint('PDF downloaded successfully to: $filePath');
        
        // Verify file exists and has content
        final file = File(filePath);
        if (await file.exists()) {
          final fileSize = await file.length();
          debugPrint('PDF file size: $fileSize bytes');
          
          if (fileSize > 0) {
            setState(() {
              _localPath = filePath;
              _isLoading = false;
              _isDownloading = false;
            });
          } else {
            throw Exception('Downloaded file is empty');
          }
        } else {
          throw Exception('Downloaded file does not exist');
        }
      } catch (e) {
        debugPrint('Error downloading PDF: $e');
        throw Exception('Failed to download PDF: $e');
      }
    } catch (e) {
      debugPrint('PDF download error: $e');
      if (mounted) {
        setState(() {
          _isError = true;
          _isLoading = false;
          _isDownloading = false;
        });
        
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to load PDF: ${e.toString()}'),
            backgroundColor: Colors.red,
            duration: const Duration(seconds: 4),
          ),
        );
      }
    }
  }

  void _onPdfViewCreated(PDFViewController controller) {
    _pdfViewController = controller;
  }

  void _onPageChanged(int? page, int? total) {
    if (page != null && total != null) {
      setState(() {
        _currentPage = page;
        _totalPages = total;
      });
    }
  }

  void _goToPage(int page) {
    _pdfViewController?.setPage(page);
    setState(() => _currentPage = page);
  }

  void _nextPage() {
    if (_currentPage < _totalPages - 1) {
      _goToPage(_currentPage + 1);
    }
  }

  void _previousPage() {
    if (_currentPage > 0) {
      _goToPage(_currentPage - 1);
    }
  }

  void _zoomIn() {
    setState(() {
      _currentZoom = (_currentZoom + 0.25).clamp(0.5, 3.0);
    });
  }

  void _zoomOut() {
    setState(() {
      _currentZoom = (_currentZoom - 0.25).clamp(0.5, 3.0);
    });
  }

  void _resetZoom() {
    setState(() => _currentZoom = 1.0);
  }

  void _toggleThumbnails() {
    setState(() => _showThumbnails = !_showThumbnails);
  }

  void _toggleSearch() {
    setState(() {
      _showSearch = !_showSearch;
      if (!_showSearch) {
        _searchQuery = '';
        _searchResults.clear();
        _currentSearchIndex = 0;
      }
    });
  }

  void _performSearch(String query) {
    setState(() {
      _searchQuery = query;
      _searchResults.clear();
      _currentSearchIndex = 0;
    });

    if (query.isEmpty) return;

    // Mock search results for demo
    final results = <int>[];
    for (int i = 0; i < _totalPages; i++) {
      if (i % 3 == 0) results.add(i);
    }

    setState(() {
      _searchResults = results;
      if (results.isNotEmpty) {
        _goToPage(results[0]);
      }
    });
  }

  void _nextSearchResult() {
    if (_searchResults.isEmpty) return;
    setState(() {
      _currentSearchIndex = (_currentSearchIndex + 1) % _searchResults.length;
      _goToPage(_searchResults[_currentSearchIndex]);
    });
  }

  void _previousSearchResult() {
    if (_searchResults.isEmpty) return;
    setState(() {
      _currentSearchIndex =
          (_currentSearchIndex - 1 + _searchResults.length) %
          _searchResults.length;
      _goToPage(_searchResults[_currentSearchIndex]);
    });
  }

  void _toggleBookmark() {
    setState(() {
      if (_bookmarkedPages.contains(_currentPage)) {
        _bookmarkedPages.remove(_currentPage);
      } else {
        _bookmarkedPages.add(_currentPage);
      }
    });
  }

  Future<void> _sharePdf() async {
    try {
      if (_localPath != null && !kIsWeb) {
        await Share.shareXFiles(
          [XFile(_localPath!)],
          subject: widget.documentTitle,
          text: 'Sharing ${widget.documentTitle}',
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to share document'),
            backgroundColor: Theme.of(context).colorScheme.error,
          ),
        );
      }
    }
  }

  Future<void> _downloadToDevice() async {
    try {
      if (kIsWeb) {
        if (widget.pdfUrl != null) {
          html.window.open(widget.pdfUrl!, '_blank');
        }
        return;
      }

      if (_localPath != null) {
        final directory = await getApplicationDocumentsDirectory();
        final fileName =
            '${widget.documentTitle}_${DateTime.now().millisecondsSinceEpoch}.pdf';
        final newPath = '${directory.path}/$fileName';
        await File(_localPath!).copy(newPath);

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Document saved to device'),
              backgroundColor: Theme.of(context).colorScheme.primary,
            ),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to save document'),
            backgroundColor: Theme.of(context).colorScheme.error,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: theme.appBarTheme.backgroundColor,
        elevation: 0,
        leading: IconButton(
          icon: CustomIconWidget(
            iconName: 'arrow_back',
            color:
                theme.appBarTheme.foregroundColor ??
                theme.colorScheme.onSurface,
            size: 24,
          ),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(
          widget.documentTitle,
          style: theme.textTheme.titleLarge?.copyWith(
            color: theme.appBarTheme.foregroundColor,
          ),
        ),
        actions: [
          IconButton(
            icon: CustomIconWidget(
              iconName: _bookmarkedPages.contains(_currentPage)
                  ? 'bookmark'
                  : 'bookmark_border',
              color:
                  theme.appBarTheme.foregroundColor ??
                  theme.colorScheme.onSurface,
              size: 24,
            ),
            onPressed: _toggleBookmark,
          ),
          IconButton(
            icon: CustomIconWidget(
              iconName: 'share',
              color:
                  theme.appBarTheme.foregroundColor ??
                  theme.colorScheme.onSurface,
              size: 24,
            ),
            onPressed: _sharePdf,
          ),
          IconButton(
            icon: CustomIconWidget(
              iconName: 'download',
              color:
                  theme.appBarTheme.foregroundColor ??
                  theme.colorScheme.onSurface,
              size: 24,
            ),
            onPressed: _downloadToDevice,
          ),
        ],
      ),
      body: _buildBody(theme),
      bottomNavigationBar: _localPath != null && !_isLoading && !_isError
          ? PdfToolbarWidget(
              currentPage: _currentPage,
              totalPages: _totalPages,
              currentZoom: _currentZoom,
              onPreviousPage: _previousPage,
              onNextPage: _nextPage,
              onZoomIn: _zoomIn,
              onZoomOut: _zoomOut,
              onResetZoom: _resetZoom,
              onToggleThumbnails: _toggleThumbnails,
              onToggleSearch: _toggleSearch,
            )
          : null,
    );
  }

  Widget _buildBody(ThemeData theme) {
    if (_isLoading) {
      return _buildLoadingState(theme);
    }

    if (_isError) {
      return _buildErrorState(theme);
    }

    if (_localPath == null) {
      return _buildErrorState(theme);
    }

    return Stack(
      children: [
        _buildPdfView(theme),
        if (_showSearch) _buildSearchOverlay(theme),
        if (_showThumbnails) _buildThumbnailsOverlay(theme),
      ],
    );
  }

  Widget _buildLoadingState(ThemeData theme) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator(color: theme.colorScheme.primary),
          SizedBox(height: 2.h),
          Text(
            _isDownloading ? 'Downloading document...' : 'Loading document...',
            style: theme.textTheme.bodyLarge?.copyWith(
              color: theme.colorScheme.onSurface,
            ),
          ),
          if (_isDownloading) ...[
            SizedBox(height: 2.h),
            Container(
              width: 60.w,
              height: 0.5.h,
              decoration: BoxDecoration(
                color: theme.colorScheme.surface,
                borderRadius: BorderRadius.circular(4),
              ),
              child: FractionallySizedBox(
                alignment: Alignment.centerLeft,
                widthFactor: _downloadProgress,
                child: Container(
                  decoration: BoxDecoration(
                    color: theme.colorScheme.primary,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
            ),
            SizedBox(height: 1.h),
            Text(
              '${(_downloadProgress * 100).toInt()}%',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildErrorState(ThemeData theme) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CustomIconWidget(
            iconName: 'error_outline',
            color: theme.colorScheme.error,
            size: 64,
          ),
          SizedBox(height: 2.h),
          Text(
            'Failed to load document',
            style: theme.textTheme.titleLarge?.copyWith(
              color: theme.colorScheme.onSurface,
            ),
          ),
          SizedBox(height: 1.h),
          Text(
            'Please check your connection and try again',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 3.h),
          ElevatedButton.icon(
            onPressed: _initializePdf,
            icon: CustomIconWidget(
              iconName: 'refresh',
              color: theme.colorScheme.onPrimary,
              size: 20,
            ),
            label: Text('Retry'),
            style: ElevatedButton.styleFrom(
              padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 1.5.h),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPdfView(ThemeData theme) {
    if (kIsWeb) {
      return Center(
        child: Text(
          'PDF viewing is not supported on web platform',
          style: theme.textTheme.bodyLarge?.copyWith(
            color: theme.colorScheme.onSurface,
          ),
        ),
      );
    }

    return PDFView(
      filePath: _localPath,
      enableSwipe: true,
      swipeHorizontal: false,
      autoSpacing: true,
      pageFling: true,
      pageSnap: true,
      defaultPage: _currentPage,
      fitPolicy: FitPolicy.WIDTH,
      preventLinkNavigation: false,
      onRender: (pages) {
        setState(() => _totalPages = pages ?? 0);
      },
      onError: (error) {
        setState(() => _isError = true);
      },
      onPageError: (page, error) {
        setState(() => _isError = true);
      },
      onViewCreated: _onPdfViewCreated,
      onPageChanged: _onPageChanged,
    );
  }

  Widget _buildSearchOverlay(ThemeData theme) {
    return Positioned(
      top: 0,
      left: 0,
      right: 0,
      child: PdfSearchWidget(
        searchQuery: _searchQuery,
        searchResults: _searchResults,
        currentSearchIndex: _currentSearchIndex,
        onSearchChanged: _performSearch,
        onNextResult: _nextSearchResult,
        onPreviousResult: _previousSearchResult,
        onClose: _toggleSearch,
      ),
    );
  }

  Widget _buildThumbnailsOverlay(ThemeData theme) {
    return Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      child: PdfThumbnailWidget(
        totalPages: _totalPages,
        currentPage: _currentPage,
        onPageSelected: (page) {
          _goToPage(page);
          _toggleThumbnails();
        },
        onClose: _toggleThumbnails,
      ),
    );
  }

  @override
  void dispose() {
    _pdfViewController = null;
    super.dispose();
  }
}
