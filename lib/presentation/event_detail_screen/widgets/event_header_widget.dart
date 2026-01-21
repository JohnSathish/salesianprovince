import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

/// Event header widget displaying hero image with gradient overlay and event title
class EventHeaderWidget extends StatelessWidget {
  final Map<String, dynamic> eventData;

  const EventHeaderWidget({super.key, required this.eventData});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SizedBox(
      width: double.infinity,
      height: 35.h,
      child: Stack(
        children: [
          // Hero image
          Positioned.fill(
            child: CustomImageWidget(
              imageUrl: eventData['heroImage'] as String,
              width: double.infinity,
              height: 35.h,
              fit: BoxFit.cover,
              semanticLabel: eventData['imageSemanticLabel'] as String,
            ),
          ),
          // Gradient overlay
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    Colors.black.withValues(alpha: 0.7),
                  ],
                  stops: const [0.3, 1.0],
                ),
              ),
            ),
          ),
          // Event title and date
          Positioned(
            left: 4.w,
            right: 4.w,
            bottom: 3.h,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  eventData['title'] as String,
                  style: theme.textTheme.headlineMedium?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 1.h),
                Row(
                  children: [
                    CustomIconWidget(
                      iconName: 'calendar_today',
                      color: Colors.white,
                      size: 16,
                    ),
                    SizedBox(width: 2.w),
                    Text(
                      eventData['displayDate'] as String,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
