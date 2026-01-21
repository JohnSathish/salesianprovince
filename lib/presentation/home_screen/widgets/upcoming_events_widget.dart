import 'dart:async';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import 'package:intl/intl.dart';

import '../../../core/app_export.dart';
import '../../../services/wordpress_service.dart';

class UpcomingEventsWidget extends StatefulWidget {
  const UpcomingEventsWidget({super.key});

  @override
  State<UpcomingEventsWidget> createState() => _UpcomingEventsWidgetState();
}

class _UpcomingEventsWidgetState extends State<UpcomingEventsWidget>
    with SingleTickerProviderStateMixin {
  final _wordPressService = WordPressService.instance;
  List<Map<String, dynamic>> _events = [];
  bool _isLoading = true;
  late AnimationController _scrollAnimController;
  late ScrollController _autoScrollController;
  Timer? _autoScrollTimer;
  int _currentEventIndex = 0;
  bool _userInteracted = false;

  @override
  void initState() {
    super.initState();
    _scrollAnimController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _autoScrollController = ScrollController();
    _loadEvents();
  }

  @override
  void dispose() {
    _autoScrollTimer?.cancel();
    _scrollAnimController.dispose();
    _autoScrollController.dispose();
    super.dispose();
  }

  /// Start automatic one-by-one scrolling with looping
  void _startAutoScroll() {
    if (_events.isEmpty || _events.length <= 1) return;

    // Cancel any existing timer
    _autoScrollTimer?.cancel();

    // Start timer that advances one event at a time
    _autoScrollTimer = Timer.periodic(const Duration(seconds: 3), (timer) {
      if (!mounted || _userInteracted || !_autoScrollController.hasClients) {
        return;
      }

      setState(() {
        // Move to next event
        _currentEventIndex++;
        
        // If we've shown all events, loop back to the beginning
        if (_currentEventIndex >= _events.length) {
          _currentEventIndex = 0;
        }
      });

      // Calculate the scroll position for the current event
      // Each event card is approximately 15.h tall + 2.5.h separator = 17.5.h total
      final eventHeight = 17.5.h;
      final targetPosition = _currentEventIndex * eventHeight;

      // Animate to the next event
      _autoScrollController.animateTo(
        targetPosition,
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeInOut,
      );

      debugPrint('📜 Auto-scroll: Event ${_currentEventIndex + 1}/${_events.length}');
    });
  }

  /// Stop auto-scroll when user interacts
  void _handleUserScroll() {
    setState(() {
      _userInteracted = true;
    });
    
    _autoScrollTimer?.cancel();
    
    // Resume auto-scroll after 8 seconds of inactivity
    Future.delayed(const Duration(seconds: 8), () {
      if (mounted) {
        setState(() {
          _userInteracted = false;
        });
        _startAutoScroll();
      }
    });
  }

  Future<void> _loadEvents() async {
    try {
      final events = await _wordPressService.fetchUpcomingEvents(perPage: 20);
      if (mounted) {
        // Filter out past events
        final upcomingEvents = events.where((event) {
          final acf = event['acf'] as Map<String, dynamic>? ?? {};
          final dateStr = acf['event_date'];
          if (dateStr == null || dateStr.isEmpty) return true;
          
          try {
            final eventDate = DateTime.parse(dateStr);
            final now = DateTime.now();
            final today = DateTime(now.year, now.month, now.day);
            final eventDay = DateTime(eventDate.year, eventDate.month, eventDate.day);
            return eventDay.isAfter(today) || eventDay.isAtSameMomentAs(today);
          } catch (e) {
            return true; // Include events with invalid dates
          }
        }).toList();

        // Show ALL upcoming events (for scrolling through all 8)
        final displayEvents = upcomingEvents;
        
        debugPrint('====================================');
        debugPrint('✅ UPCOMING EVENTS LOADED - ONE BY ONE SCROLL');
        debugPrint('Total fetched: ${events.length}');
        debugPrint('After filtering past events: ${upcomingEvents.length}');
        debugPrint('Displaying ALL: ${displayEvents.length} events');
        for (var i = 0; i < displayEvents.length; i++) {
          final event = displayEvents[i];
          final title = event['title']?['rendered'] ?? 'No title';
          debugPrint('  ${i + 1}. $title');
        }
        debugPrint('Will auto-scroll through each event one by one');
        debugPrint('====================================');
        
        setState(() {
          _events = displayEvents;
          _isLoading = false;
        });

        // Start entry animation
        _scrollAnimController.forward();
        
        // Start one-by-one auto-scroll after initial delay
        Future.delayed(const Duration(seconds: 4), () {
          if (mounted) {
            _startAutoScroll();
          }
        });
      }
    } catch (e) {
      debugPrint('Error loading events: $e');
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  Map<String, String> _parseDateData(String? dateStr) {
    if (dateStr == null || dateStr.isEmpty) {
      return {'date': '01', 'month': 'JAN', 'year': '2026'};
    }
    
    try {
      final date = DateTime.parse(dateStr);
      return {
        'date': DateFormat('dd').format(date),
        'month': DateFormat('MMM').format(date).toUpperCase(),
        'year': DateFormat('yyyy').format(date),
      };
    } catch (e) {
      return {'date': '01', 'month': 'JAN', 'year': '2026'};
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    if (_isLoading) {
      return Padding(
        padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
        child: Center(
          child: CircularProgressIndicator(color: AppTheme.brightPurple),
        ),
      );
    }

    if (_events.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 4.w),
          child: Row(
            children: [
              Container(
                padding: EdgeInsets.all(2.5.w),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [AppTheme.brightPurple, AppTheme.accentPurple],
                  ),
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: AppTheme.brightPurple.withOpacity(0.4),
                      blurRadius: 8,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: CustomIconWidget(
                  iconName: 'event',
                  color: AppTheme.pureWhite,
                  size: 24,
                ),
              ),
              SizedBox(width: 3.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Upcoming Events',
                      style: theme.textTheme.titleLarge?.copyWith(
                        color: AppTheme.pureWhite,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Container(
                      width: 15.w,
                      height: 2.5,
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
              // Event counter indicator
              Container(
                padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 0.8.h),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      AppTheme.brightPurple.withOpacity(0.3),
                      AppTheme.accentPurple.withOpacity(0.3),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: AppTheme.brightPurple.withOpacity(0.5),
                    width: 1.5,
                  ),
                ),
                child: Text(
                  '${_currentEventIndex + 1}/${_events.length}',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: AppTheme.pureWhite,
                    fontWeight: FontWeight.w700,
                    fontSize: 13,
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 2.h),
        // Display events in an independently scrollable container with auto-scroll
        Container(
          height: 50.h, // Fixed height - events scroll independently
          padding: EdgeInsets.symmetric(horizontal: 4.w),
          child: NotificationListener<ScrollNotification>(
            onNotification: (ScrollNotification notification) {
              if (notification is ScrollStartNotification) {
                _handleUserScroll();
              }
              return false;
            },
            child: ListView.separated(
              controller: _autoScrollController, // Auto-scroll controller
              physics: const BouncingScrollPhysics(), // Smooth scrolling
              itemCount: _events.length,
              separatorBuilder: (context, index) => SizedBox(height: 2.5.h),
              itemBuilder: (context, index) {
                final event = _events[index];
                return TweenAnimationBuilder<double>(
                  key: ValueKey(event['id']),
                  tween: Tween(begin: 0.0, end: 1.0),
                  duration: Duration(milliseconds: 400 + (index * 150)),
                  curve: Curves.easeOutCubic,
                  builder: (context, value, child) {
                    return Transform.translate(
                      offset: Offset(0, 30 * (1 - value)),
                      child: Opacity(
                        opacity: value,
                        child: child,
                      ),
                    );
                  },
                  child: _buildEventCard(context, event, theme),
                );
              },
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildEventCard(
    BuildContext context,
    Map<String, dynamic> event,
    ThemeData theme,
  ) {
    final acf = event['acf'] as Map<String, dynamic>? ?? {};
    final dateData = _parseDateData(acf['event_date']);
    final title = event['title']?['rendered'] ?? 'Event';
    final location = acf['event_location'] ?? '';
    final time = acf['event_time'] ?? '';

    return GestureDetector(
      onTap: () {
        // TODO: Navigate to event detail
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Event details: $title'),
            duration: const Duration(seconds: 2),
          ),
        );
      },
      child: Container(
        padding: EdgeInsets.all(3.5.w),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              AppTheme.cardDark,
              AppTheme.surfaceDark,
            ],
          ),
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.3),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
          border: Border.all(
            color: AppTheme.brightPurple.withOpacity(0.2),
            width: 1,
          ),
        ),
        child: Row(
          children: [
            // Enhanced Date Badge
            Container(
              width: 18.w,
              height: 18.w,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [AppTheme.brightPurple, AppTheme.accentPurple],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: AppTheme.brightPurple.withOpacity(0.4),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    dateData['date']!,
                    style: theme.textTheme.headlineMedium?.copyWith(
                      color: AppTheme.pureWhite,
                      fontWeight: FontWeight.w800,
                      height: 1.0,
                    ),
                  ),
                  Text(
                    dateData['month']!,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: AppTheme.pureWhite.withValues(alpha: 0.95),
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.5,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(width: 4.w),
            // Event Details
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: AppTheme.pureWhite,
                      fontWeight: FontWeight.w700,
                      fontSize: 16,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (location.isNotEmpty) ...[
                    SizedBox(height: 1.2.h),
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            color: AppTheme.brightPurple.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: CustomIconWidget(
                            iconName: 'location_on',
                            color: AppTheme.brightPurple,
                            size: 14,
                          ),
                        ),
                        SizedBox(width: 2.w),
                        Expanded(
                          child: Text(
                            location,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: AppTheme.softGray,
                              fontSize: 13,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ],
                  if (time.isNotEmpty) ...[
                    SizedBox(height: 0.8.h),
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            color: AppTheme.brightPurple.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: CustomIconWidget(
                            iconName: 'schedule',
                            color: AppTheme.brightPurple,
                            size: 14,
                          ),
                        ),
                        SizedBox(width: 2.w),
                        Text(
                          time,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: AppTheme.softGray,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
            
            // Chevron indicator
            Container(
              padding: EdgeInsets.all(1.5.w),
              decoration: BoxDecoration(
                color: AppTheme.brightPurple.withOpacity(0.15),
                borderRadius: BorderRadius.circular(8),
              ),
              child: CustomIconWidget(
                iconName: 'chevron_right',
                color: AppTheme.brightPurple,
                size: 20,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
