import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:share_plus/share_plus.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import '../../widgets/custom_icon_widget.dart';
import './widgets/event_action_buttons_widget.dart';
import './widgets/event_description_widget.dart';
import './widgets/event_details_card_widget.dart';
import './widgets/event_header_widget.dart';
import './widgets/event_map_widget.dart';
import './widgets/related_events_widget.dart';

/// Event Detail Screen showcasing comprehensive event information
/// with registration and sharing capabilities
class EventDetailScreen extends StatefulWidget {
  const EventDetailScreen({super.key});

  @override
  State<EventDetailScreen> createState() => _EventDetailScreenState();
}

class _EventDetailScreenState extends State<EventDetailScreen> {
  bool _isLoading = false;
  late Map<String, dynamic> _eventData;
  late List<Map<String, dynamic>> _relatedEvents;

  @override
  void initState() {
    super.initState();
    _initializeEventData();
  }

  void _initializeEventData() {
    _eventData = {
      'id': 1,
      'title': 'Youth Leadership Summit 2026',
      'displayDate': '15 March 2026',
      'fullDate': 'Saturday, March 15, 2026',
      'time': '9:00 AM - 5:00 PM',
      'location': 'Don Bosco Institute, Guwahati',
      'organizer': 'Salesian Youth Movement',
      'registrationStatus': 'open',
      'description':
          'Join us for an inspiring day of leadership development, spiritual growth, and community building. This summit brings together young leaders from across Northeast India to explore the Salesian charism and develop skills for serving youth in their communities. The event features keynote speakers, interactive workshops, panel discussions, and networking opportunities. Participants will engage with topics including servant leadership, youth ministry, social justice, and personal spiritual formation. The summit is designed for youth aged 18-30 who are passionate about making a difference in their communities through the Salesian spirit of loving kindness and reason.',
      'heroImage':
          'https://img.rocket.new/generatedImages/rocket_gen_img_14e847b0b-1765167313384.png',
      'imageSemanticLabel':
          'Large conference hall filled with young people attending a leadership event, with stage lighting and presentation screens visible',
      'mapPreview':
          'https://img.rocket.new/generatedImages/rocket_gen_img_14e847b0b-1765167313384.png',
      'attendeeCount': 156,
    };

    _relatedEvents = [
      {
        'id': 2,
        'title': 'Annual Retreat for Educators',
        'date': '22 March 2026',
        'location': 'Don Bosco Retreat Centre, Shillong',
        'image':
            'https://img.rocket.new/generatedImages/rocket_gen_img_1f7a5200b-1767663863546.png',
        'imageSemanticLabel':
            'Peaceful retreat center with chapel and meditation gardens surrounded by pine trees',
      },
      {
        'id': 3,
        'title': 'Community Service Day',
        'date': '5 April 2026',
        'location': 'Various Locations, Guwahati',
        'image':
            'https://img.rocket.new/generatedImages/rocket_gen_img_1d3331ed1-1767471035586.png',
        'imageSemanticLabel':
            'Group of volunteers in matching t-shirts working together on community service project',
      },
      {
        'id': 4,
        'title': 'Don Bosco Feast Day Celebration',
        'date': '31 January 2027',
        'location': 'All Salesian Houses',
        'image':
            'https://img.rocket.new/generatedImages/rocket_gen_img_1863c66bc-1768930931351.png',
        'imageSemanticLabel':
            'Festive celebration with decorations, candles, and religious imagery honoring Don Bosco',
      },
    ];
  }

  Future<void> _handleRefresh() async {
    setState(() {
      _isLoading = true;
    });

    await Future.delayed(const Duration(seconds: 1));

    setState(() {
      _isLoading = false;
    });

    Fluttertoast.showToast(
      msg: 'Event details updated',
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      backgroundColor: Colors.black.withValues(alpha: 0.8),
      textColor: Colors.white,
    );
  }

  void _handleRegister() {
    final status = _eventData['registrationStatus'] as String;

    if (status == 'open') {
      Fluttertoast.showToast(
        msg: 'Registration form opening...',
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: Colors.black.withValues(alpha: 0.8),
        textColor: Colors.white,
      );
    } else if (status == 'waitlist') {
      Fluttertoast.showToast(
        msg: 'Joining waitlist...',
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: Colors.black.withValues(alpha: 0.8),
        textColor: Colors.white,
      );
    }
  }

  void _handleAddToCalendar() {
    Fluttertoast.showToast(
      msg: 'Event added to calendar',
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      backgroundColor: Colors.black.withValues(alpha: 0.8),
      textColor: Colors.white,
    );
  }

  void _handleShare() {
    final eventTitle = _eventData['title'] as String;
    final eventDate = _eventData['fullDate'] as String;
    final eventLocation = _eventData['location'] as String;

    Share.share(
      'Join me at $eventTitle\n\nDate: $eventDate\nLocation: $eventLocation\n\nRegister now through the Salesian Province app!',
      subject: eventTitle,
    );
  }

  void _handleMapTap() {
    Fluttertoast.showToast(
      msg: 'Opening full map view...',
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      backgroundColor: Colors.black.withValues(alpha: 0.8),
      textColor: Colors.white,
    );
  }

  void _handleDirectionsTap() {
    Fluttertoast.showToast(
      msg: 'Opening navigation app...',
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      backgroundColor: Colors.black.withValues(alpha: 0.8),
      textColor: Colors.white,
    );
  }

  void _handleRelatedEventTap(Map<String, dynamic> event) {
    Navigator.of(
      context,
      rootNavigator: true,
    ).pushNamed('/event-detail-screen');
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
              Expanded(
                child: RefreshIndicator(
                  onRefresh: _handleRefresh,
                  color: theme.colorScheme.primary,
                  child: CustomScrollView(
                    slivers: [
                      SliverAppBar(
                        expandedHeight: 35.h,
                        pinned: true,
                        backgroundColor: theme.scaffoldBackgroundColor,
                        leading: Container(
                          margin: EdgeInsets.all(2.w),
                          decoration: BoxDecoration(
                            color: Colors.black.withValues(alpha: 0.5),
                            shape: BoxShape.circle,
                          ),
                          child: IconButton(
                            icon: CustomIconWidget(
                              iconName: 'arrow_back',
                              color: Colors.white,
                              size: 24,
                            ),
                            onPressed: () => Navigator.of(context).pop(),
                          ),
                        ),
                        flexibleSpace: FlexibleSpaceBar(
                          background: EventHeaderWidget(eventData: _eventData),
                        ),
                      ),
                      SliverToBoxAdapter(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(height: 2.h),
                            EventDetailsCardWidget(eventData: _eventData),
                            EventDescriptionWidget(
                              description: _eventData['description'] as String,
                            ),
                            EventMapWidget(
                              eventData: _eventData,
                              onMapTap: _handleMapTap,
                              onDirectionsTap: _handleDirectionsTap,
                            ),
                            if (_eventData['attendeeCount'] != null)
                              Padding(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 4.w,
                                  vertical: 1.h,
                                ),
                                child: Container(
                                  padding: EdgeInsets.all(3.w),
                                  decoration: BoxDecoration(
                                    color: theme.cardColor,
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Row(
                                    children: [
                                      CustomIconWidget(
                                        iconName: 'people',
                                        color: theme.colorScheme.primary,
                                        size: 20,
                                      ),
                                      SizedBox(width: 2.w),
                                      Text(
                                        '${_eventData['attendeeCount']} people registered',
                                        style: theme.textTheme.bodyMedium
                                            ?.copyWith(
                                              fontWeight: FontWeight.w500,
                                            ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            RelatedEventsWidget(
                              relatedEvents: _relatedEvents,
                              onEventTap: _handleRelatedEventTap,
                            ),
                            SizedBox(height: 12.h),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: EventActionButtonsWidget(
              registrationStatus: _eventData['registrationStatus'] as String,
              onRegisterTap: _handleRegister,
              onAddToCalendarTap: _handleAddToCalendar,
              onShareTap: _handleShare,
            ),
          ),
          if (_isLoading)
            Positioned.fill(
              child: Container(
                color: Colors.black.withValues(alpha: 0.3),
                child: Center(
                  child: CircularProgressIndicator(
                    color: theme.colorScheme.primary,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
