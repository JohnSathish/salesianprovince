import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../widgets/custom_icon_widget.dart';

/// Event details card displaying essential information
class EventDetailsCardWidget extends StatelessWidget {
  final Map<String, dynamic> eventData;

  const EventDetailsCardWidget({super.key, required this.eventData});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildDetailRow(
            context,
            icon: 'schedule',
            label: 'Date & Time',
            value: '${eventData['fullDate']}\n${eventData['time']}',
          ),
          SizedBox(height: 2.h),
          _buildDetailRow(
            context,
            icon: 'location_on',
            label: 'Location',
            value: eventData['location'] as String,
          ),
          SizedBox(height: 2.h),
          _buildDetailRow(
            context,
            icon: 'person',
            label: 'Organizer',
            value: eventData['organizer'] as String,
          ),
          SizedBox(height: 2.h),
          _buildStatusBadge(context),
        ],
      ),
    );
  }

  Widget _buildDetailRow(
    BuildContext context, {
    required String icon,
    required String label,
    required String value,
  }) {
    final theme = Theme.of(context);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: EdgeInsets.all(2.w),
          decoration: BoxDecoration(
            color: theme.colorScheme.primary.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: CustomIconWidget(
            iconName: icon,
            color: theme.colorScheme.primary,
            size: 20,
          ),
        ),
        SizedBox(width: 3.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: theme.textTheme.labelMedium?.copyWith(
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
                ),
              ),
              SizedBox(height: 0.5.h),
              Text(
                value,
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildStatusBadge(BuildContext context) {
    final theme = Theme.of(context);
    final status = eventData['registrationStatus'] as String;

    Color badgeColor;
    String badgeText;

    switch (status) {
      case 'open':
        badgeColor = const Color(0xFF10b981);
        badgeText = 'Registration Open';
        break;
      case 'waitlist':
        badgeColor = const Color(0xFFfbbf24);
        badgeText = 'Waitlist Available';
        break;
      case 'closed':
        badgeColor = const Color(0xFFef4444);
        badgeText = 'Registration Closed';
        break;
      default:
        badgeColor = theme.colorScheme.primary;
        badgeText = 'Registration Status Unknown';
    }

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 1.h),
      decoration: BoxDecoration(
        color: badgeColor.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: badgeColor.withValues(alpha: 0.3), width: 1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          CustomIconWidget(
            iconName: status == 'open'
                ? 'check_circle'
                : status == 'waitlist'
                ? 'schedule'
                : 'cancel',
            color: badgeColor,
            size: 16,
          ),
          SizedBox(width: 2.w),
          Text(
            badgeText,
            style: theme.textTheme.labelMedium?.copyWith(
              color: badgeColor,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
