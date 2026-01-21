import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import '../../services/wordpress_service.dart';
import '../../models/wordpress_post.dart';
import './widgets/empty_state_widget.dart';
import './widgets/notification_card_widget.dart';
import './widgets/notification_filter_widget.dart';

/// Notifications Screen - Comprehensive notification history with file attachment handling
///
/// Features:
/// - Bottom tab bar navigation (Notifications tab active)
/// - Red badge count indicator for unread items
/// - Sticky header with 'Mark All Read' action and filter options
/// - Dark gradient background with vertical-scrolling notification cards
/// - Swipe gestures for mark read/unread and delete actions
/// - File attachment support (PDF, images, DOC/DOCX)
/// - Deep linking capabilities
/// - Pull-to-refresh functionality
/// - Multi-select mode for bulk actions
/// - Search and filter functionality
class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  // Filter state
  String _selectedFilter = 'All';
  bool _isSearching = false;
  final TextEditingController _searchController = TextEditingController();
  final _wordPressService = WordPressService.instance;

  // Multi-select state
  bool _isMultiSelectMode = false;
  final Set<int> _selectedNotifications = {};

  // Loading state
  bool _isLoading = true;
  
  // Notifications data from WordPress
  List<Map<String, dynamic>> _notifications = [];

  // Filtered notifications based on search and filter
  List<Map<String, dynamic>> get _filteredNotifications {
    var filtered = _notifications;

    // Apply filter
    if (_selectedFilter != 'All') {
      filtered = filtered
          .where((n) => n['type'] == _selectedFilter.toLowerCase())
          .toList();
    }

    // Apply search
    if (_isSearching && _searchController.text.isNotEmpty) {
      final query = _searchController.text.toLowerCase();
      filtered = filtered.where((n) {
        return (n['title'] as String).toLowerCase().contains(query) ||
            (n['message'] as String).toLowerCase().contains(query) ||
            (n['sender'] as String).toLowerCase().contains(query);
      }).toList();
    }

    return filtered;
  }

  int get _unreadCount =>
      _notifications.where((n) => !(n['isRead'] as bool)).length;

  @override
  void initState() {
    super.initState();
    _loadNotifications();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  /// Load notifications/circulars from WordPress
  Future<void> _loadNotifications() async {
    try {
      setState(() => _isLoading = true);

      // Try to fetch circulars from WordPress
      final circularsData = await _wordPressService.fetchCirculars(perPage: 20);

      if (circularsData.isNotEmpty) {
        final notifications = circularsData.map((data) {
          final post = WordPressPost.fromJson(data);
          // Get author name from embedded data
          String senderName = 'Province Office';
          try {
            final embedded = data['_embedded'];
            if (embedded != null && embedded['author'] != null && embedded['author'].isNotEmpty) {
              senderName = embedded['author'][0]['name'] ?? 'Province Office';
            }
          } catch (e) {
            debugPrint('Could not extract author name: $e');
          }

          // Get attachment URL properly
          String? attachmentUrl;
          try {
            final acf = data['acf'];
            if (acf != null) {
              attachmentUrl = acf['attachment_url']?.toString() ?? acf['circular_pdf']?.toString();
            }
          } catch (e) {
            debugPrint('Could not extract attachment URL: $e');
          }

          return {
            'id': post.id,
            'sender': senderName,
            'timestamp': post.date,
            'title': post.title,
            'message': post.excerpt,
            'isRead': false,
            'type': 'announcement',
            'hasAttachment': attachmentUrl != null && attachmentUrl.isNotEmpty,
            'attachmentType': attachmentUrl != null && attachmentUrl.endsWith('.pdf') ? 'pdf' : 'link',
            'attachmentUrl': attachmentUrl ?? post.link,
            'attachmentName': '${post.title}.pdf',
            'thumbnailUrl': post.featuredImage,
            'semanticLabel': 'Notification: ${post.title}',
          };
        }).toList();

        if (mounted) {
          setState(() {
            _notifications = notifications;
            _isLoading = false;
          });
        }
      } else {
        // Fallback: use recent posts as notifications
        await _loadFromPosts();
      }
    } catch (e) {
      debugPrint('Error loading notifications: $e');
      await _loadFromPosts();
    }
  }

  /// Fallback: Load recent posts as notifications
  Future<void> _loadFromPosts() async {
    try {
      final postsData = await _wordPressService.fetchPosts(perPage: 10);
      
      if (postsData.isNotEmpty) {
        final notifications = postsData.map((data) {
          final post = WordPressPost.fromJson(data);
          // Get author name from embedded data
          String senderName = 'Editorial Team';
          try {
            final embedded = data['_embedded'];
            if (embedded != null && embedded['author'] != null && embedded['author'].isNotEmpty) {
              senderName = embedded['author'][0]['name'] ?? 'Editorial Team';
            }
          } catch (e) {
            debugPrint('Could not extract author name: $e');
          }

          return {
            'id': post.id,
            'sender': senderName,
            'timestamp': post.date,
            'title': post.title,
            'message': post.excerpt,
            'isRead': false,
            'type': 'announcement',
            'hasAttachment': post.featuredImage != null,
            'attachmentType': 'link',
            'attachmentUrl': post.link,
            'attachmentName': 'Read Article',
            'thumbnailUrl': post.featuredImage,
            'semanticLabel': 'News: ${post.title}',
          };
        }).toList();

        if (mounted) {
          setState(() {
            _notifications = notifications;
            _isLoading = false;
          });
        }
      } else {
        if (mounted) {
          setState(() {
            _isLoading = false;
          });
        }
      }
    } catch (e) {
      debugPrint('Error loading posts as notifications: $e');
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  void _markAllAsRead() {
    setState(() {
      for (var notification in _notifications) {
        notification['isRead'] = true;
      }
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('All notifications marked as read'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  void _toggleNotificationRead(int id) {
    setState(() {
      final notification = _notifications.firstWhere((n) => n['id'] == id);
      notification['isRead'] = !(notification['isRead'] as bool);
    });
  }

  void _deleteNotification(int id) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Notification'),
        content: const Text(
          'Are you sure you want to delete this notification?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              setState(() {
                _notifications.removeWhere((n) => n['id'] == id);
              });
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Notification deleted'),
                  duration: Duration(seconds: 2),
                ),
              );
            },
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  void _toggleMultiSelect(int id) {
    setState(() {
      if (_selectedNotifications.contains(id)) {
        _selectedNotifications.remove(id);
        if (_selectedNotifications.isEmpty) {
          _isMultiSelectMode = false;
        }
      } else {
        _selectedNotifications.add(id);
      }
    });
  }

  void _startMultiSelect(int id) {
    setState(() {
      _isMultiSelectMode = true;
      _selectedNotifications.add(id);
    });
  }

  void _cancelMultiSelect() {
    setState(() {
      _isMultiSelectMode = false;
      _selectedNotifications.clear();
    });
  }

  void _bulkMarkAsRead() {
    setState(() {
      for (var id in _selectedNotifications) {
        final notification = _notifications.firstWhere((n) => n['id'] == id);
        notification['isRead'] = true;
      }
      _cancelMultiSelect();
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          '${_selectedNotifications.length} notifications marked as read',
        ),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _bulkDelete() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Notifications'),
        content: Text(
          'Are you sure you want to delete ${_selectedNotifications.length} notifications?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              setState(() {
                _notifications.removeWhere(
                  (n) => _selectedNotifications.contains(n['id']),
                );
                _cancelMultiSelect();
              });
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Notifications deleted'),
                  duration: Duration(seconds: 2),
                ),
              );
            },
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  void _openNotificationDetail(Map<String, dynamic> notification) {
    // Mark as read when opened
    if (!(notification['isRead'] as bool)) {
      _toggleNotificationRead(notification['id'] as int);
    }

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => _buildNotificationDetailSheet(notification),
    );
  }

  Widget _buildNotificationDetailSheet(Map<String, dynamic> notification) {
    final theme = Theme.of(context);

    return Container(
      height: 85.h,
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        children: [
          // Handle bar
          Container(
            margin: EdgeInsets.symmetric(vertical: 1.h),
            width: 12.w,
            height: 0.5.h,
            decoration: BoxDecoration(
              color: theme.colorScheme.onSurface.withValues(alpha: 0.3),
              borderRadius: BorderRadius.circular(2),
            ),
          ),

          // Header
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        notification['sender'] as String,
                        style: theme.textTheme.titleMedium?.copyWith(
                          color: theme.colorScheme.primary,
                        ),
                      ),
                      SizedBox(height: 0.5.h),
                      Text(
                        _formatTimestamp(notification['timestamp'] as DateTime),
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurface.withValues(
                            alpha: 0.6,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: CustomIconWidget(
                    iconName: 'close',
                    color: theme.colorScheme.onSurface,
                    size: 24,
                  ),
                ),
              ],
            ),
          ),

          Divider(height: 1, color: theme.dividerColor),

          // Content
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(4.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    notification['title'] as String,
                    style: theme.textTheme.headlineSmall,
                  ),
                  SizedBox(height: 2.h),
                  Text(
                    notification['message'] as String,
                    style: theme.textTheme.bodyLarge?.copyWith(height: 1.6),
                  ),

                  // Attachment section
                  if (notification['hasAttachment'] == true) ...[
                    SizedBox(height: 3.h),
                    _buildAttachmentSection(notification),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAttachmentSection(Map<String, dynamic> notification) {
    final theme = Theme.of(context);
    final attachmentType = notification['attachmentType'] as String;

    return Container(
      padding: EdgeInsets.all(3.w),
      decoration: BoxDecoration(
        color: theme.colorScheme.primary.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: theme.colorScheme.primary.withValues(alpha: 0.3),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CustomIconWidget(
                iconName: attachmentType == 'pdf'
                    ? 'picture_as_pdf'
                    : attachmentType == 'image'
                    ? 'image'
                    : 'link',
                color: theme.colorScheme.primary,
                size: 24,
              ),
              SizedBox(width: 2.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Attachment',
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: theme.colorScheme.onSurface.withValues(
                          alpha: 0.6,
                        ),
                      ),
                    ),
                    Text(
                      notification['attachmentName'] as String,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w500,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),

          if (attachmentType == 'image' &&
              notification['thumbnailUrl'] != null) ...[
            SizedBox(height: 2.h),
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: CustomImageWidget(
                imageUrl: notification['thumbnailUrl'] as String,
                width: double.infinity,
                height: 30.h,
                fit: BoxFit.cover,
                semanticLabel: notification['semanticLabel'] as String,
              ),
            ),
          ],

          SizedBox(height: 2.h),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () => _handleAttachmentOpen(notification),
              icon: CustomIconWidget(
                iconName: attachmentType == 'link' ? 'open_in_new' : 'download',
                color: theme.colorScheme.onPrimary,
                size: 20,
              ),
              label: Text(attachmentType == 'link' ? 'Open Link' : 'Download'),
            ),
          ),
        ],
      ),
    );
  }

  void _handleAttachmentOpen(Map<String, dynamic> notification) {
    final attachmentType = notification['attachmentType'] as String;

    if (attachmentType == 'pdf') {
      Navigator.of(context, rootNavigator: true).pushNamed(
        '/pdf-viewer-screen',
        arguments: {
          'url': notification['attachmentUrl'],
          'title': notification['attachmentName'],
        },
      );
    } else if (attachmentType == 'image') {
      Navigator.of(context, rootNavigator: true).pushNamed(
        '/photo-gallery-screen',
        arguments: {
          'images': [notification['attachmentUrl']],
          'initialIndex': 0,
        },
      );
    } else if (attachmentType == 'link') {
      // Open external URL
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Opening ${notification['attachmentUrl']}'),
          duration: const Duration(seconds: 2),
        ),
      );
    }
  }

  String _formatTimestamp(DateTime timestamp) {
    final now = DateTime.now();
    final difference = now.difference(timestamp);

    if (difference.inMinutes < 60) {
      return '${difference.inMinutes}m ago';
    } else if (difference.inHours < 24) {
      return '${difference.inHours}h ago';
    } else if (difference.inDays < 7) {
      return '${difference.inDays}d ago';
    } else {
      return '${timestamp.day}/${timestamp.month}/${timestamp.year}';
    }
  }

  Future<void> _handleRefresh() async {
    await _loadNotifications();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      children: [
        // Custom App Bar
        Container(
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF1a1a2e), Color(0xFF16213e)],
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.1),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: SafeArea(
            bottom: false,
            child: Column(
              children: [
                // Top bar
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
                  child: Row(
                    children: [
                      if (_isMultiSelectMode) ...[
                        IconButton(
                          onPressed: _cancelMultiSelect,
                          icon: CustomIconWidget(
                            iconName: 'close',
                            color: Colors.white,
                            size: 24,
                          ),
                        ),
                        SizedBox(width: 2.w),
                        Text(
                          '${_selectedNotifications.length} selected',
                          style: theme.textTheme.titleMedium?.copyWith(
                            color: Colors.white,
                          ),
                        ),
                        const Spacer(),
                        IconButton(
                          onPressed: _bulkMarkAsRead,
                          icon: CustomIconWidget(
                            iconName: 'done_all',
                            color: Colors.white,
                            size: 24,
                          ),
                        ),
                        IconButton(
                          onPressed: _bulkDelete,
                          icon: CustomIconWidget(
                            iconName: 'delete',
                            color: Colors.white,
                            size: 24,
                          ),
                        ),
                      ] else ...[
                        Expanded(
                          child: _isSearching
                              ? TextField(
                                  controller: _searchController,
                                  autofocus: true,
                                  style: theme.textTheme.bodyLarge?.copyWith(
                                    color: Colors.white,
                                  ),
                                  decoration: InputDecoration(
                                    hintText: 'Search notifications...',
                                    hintStyle: theme.textTheme.bodyLarge
                                        ?.copyWith(
                                          color: Colors.white.withValues(
                                            alpha: 0.6,
                                          ),
                                        ),
                                    border: InputBorder.none,
                                    prefixIcon: CustomIconWidget(
                                      iconName: 'search',
                                      color: Colors.white,
                                      size: 24,
                                    ),
                                  ),
                                  onChanged: (value) => setState(() {}),
                                )
                              : Row(
                                  children: [
                                    Text(
                                      'Notifications',
                                      style: theme.textTheme.headlineSmall
                                          ?.copyWith(
                                            color: Colors.white,
                                            fontWeight: FontWeight.w600,
                                          ),
                                    ),
                                    if (_unreadCount > 0) ...[
                                      SizedBox(width: 2.w),
                                      Container(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 2.w,
                                          vertical: 0.5.h,
                                        ),
                                        decoration: BoxDecoration(
                                          color: const Color(0xFFef4444),
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                        ),
                                        child: Text(
                                          _unreadCount.toString(),
                                          style: theme.textTheme.labelSmall
                                              ?.copyWith(
                                                color: Colors.white,
                                                fontWeight: FontWeight.w600,
                                              ),
                                        ),
                                      ),
                                    ],
                                  ],
                                ),
                        ),
                        IconButton(
                          onPressed: () {
                            setState(() {
                              _isSearching = !_isSearching;
                              if (!_isSearching) {
                                _searchController.clear();
                              }
                            });
                          },
                          icon: CustomIconWidget(
                            iconName: _isSearching ? 'close' : 'search',
                            color: Colors.white,
                            size: 24,
                          ),
                        ),
                        if (!_isSearching && _unreadCount > 0)
                          TextButton(
                            onPressed: _markAllAsRead,
                            child: Text(
                              'Mark All Read',
                              style: theme.textTheme.labelLarge?.copyWith(
                                color: const Color(0xFFa855f7),
                              ),
                            ),
                          ),
                      ],
                    ],
                  ),
                ),

                // Filter chips
                if (!_isMultiSelectMode)
                  NotificationFilterWidget(
                    selectedFilter: _selectedFilter,
                    onFilterChanged: (filter) {
                      setState(() {
                        _selectedFilter = filter;
                      });
                    },
                  ),
              ],
            ),
          ),
        ),

        // Notifications list
        Expanded(
          child: _isLoading
              ? Center(
                  child: CircularProgressIndicator(
                    color: theme.colorScheme.primary,
                  ),
                )
              : _filteredNotifications.isEmpty
                  ? const EmptyStateWidget()
                  : RefreshIndicator(
                  onRefresh: _handleRefresh,
                  color: theme.colorScheme.primary,
                  child: ListView.builder(
                    padding: EdgeInsets.symmetric(vertical: 2.h),
                    itemCount: _filteredNotifications.length,
                    itemBuilder: (context, index) {
                      final notification = _filteredNotifications[index];
                      final isSelected = _selectedNotifications.contains(
                        notification['id'],
                      );

                      return Slidable(
                        key: ValueKey(notification['id']),
                        startActionPane: ActionPane(
                          motion: const ScrollMotion(),
                          children: [
                            SlidableAction(
                              onPressed: (_) => _toggleNotificationRead(
                                notification['id'] as int,
                              ),
                              backgroundColor: theme.colorScheme.primary,
                              foregroundColor: Colors.white,
                              icon: (notification['isRead'] as bool)
                                  ? Icons.mark_email_unread
                                  : Icons.mark_email_read,
                              label: (notification['isRead'] as bool)
                                  ? 'Unread'
                                  : 'Read',
                            ),
                          ],
                        ),
                        endActionPane: ActionPane(
                          motion: const ScrollMotion(),
                          children: [
                            SlidableAction(
                              onPressed: (_) => _deleteNotification(
                                notification['id'] as int,
                              ),
                              backgroundColor: const Color(0xFFef4444),
                              foregroundColor: Colors.white,
                              icon: Icons.delete,
                              label: 'Delete',
                            ),
                          ],
                        ),
                        child: NotificationCardWidget(
                          notification: notification,
                          isSelected: isSelected,
                          isMultiSelectMode: _isMultiSelectMode,
                          onTap: () {
                            if (_isMultiSelectMode) {
                              _toggleMultiSelect(notification['id'] as int);
                            } else {
                              _openNotificationDetail(notification);
                            }
                          },
                          onLongPress: () {
                            if (!_isMultiSelectMode) {
                              _startMultiSelect(notification['id'] as int);
                            }
                          },
                        ),
                      );
                    },
                  ),
                ),
        ),
      ],
    );
  }
}
