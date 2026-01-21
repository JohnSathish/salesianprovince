import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/app_export.dart';

class ContactScreen extends StatelessWidget {
  const ContactScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: AppTheme.surfaceDark,
      appBar: AppBar(
        title: const Text('Contact Us'),
        backgroundColor: AppTheme.cardDark,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.of(context).pushReplacementNamed('/home-screen');
          },
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Header Card
            Container(
              margin: EdgeInsets.all(4.w),
              padding: EdgeInsets.all(5.w),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    AppTheme.brightPurple,
                    AppTheme.accentPurple,
                  ],
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: AppTheme.brightPurple.withOpacity(0.3),
                    blurRadius: 20,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Icon(
                    Icons.location_city,
                    size: 60,
                    color: AppTheme.pureWhite,
                  ),
                  SizedBox(height: 2.h),
                  Text(
                    'Province of Mary Help of Christians Guwahati',
                    style: theme.textTheme.titleLarge?.copyWith(
                      color: AppTheme.pureWhite,
                      fontWeight: FontWeight.w700,
                      fontSize: 20,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 1.h),
                  Text(
                    'Salesians of Don Bosco – Guwahati Province',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: AppTheme.pureWhite.withOpacity(0.9),
                      fontWeight: FontWeight.w500,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),

            // Address Card
            _buildInfoCard(
              context,
              icon: Icons.location_on,
              title: 'Address',
              content: 'A. R. Baruah Road, Post Box – 145\nPanbazar, Guwahati, India',
              onTap: () => _openMaps(context),
              actionLabel: 'OPEN IN MAPS',
            ),

            // Phone Card
            _buildInfoCard(
              context,
              icon: Icons.phone,
              title: 'Phone',
              content: '(0361) 2603531\n+91 6901133668',
              onTap: () => _makeCall(context, '+916901133668'),
              actionLabel: 'CALL NOW',
            ),

            // Map Card
            Container(
              margin: EdgeInsets.all(4.w),
              decoration: BoxDecoration(
                color: AppTheme.cardDark,
                borderRadius: BorderRadius.circular(16),
                boxShadow: AppTheme.getCardShadow(),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsets.all(4.w),
                    child: Row(
                      children: [
                        Container(
                          padding: EdgeInsets.all(2.w),
                          decoration: BoxDecoration(
                            color: AppTheme.brightPurple.withOpacity(0.2),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.map,
                            color: AppTheme.brightPurple,
                            size: 24,
                          ),
                        ),
                        SizedBox(width: 3.w),
                        Text(
                          'Location Map',
                          style: theme.textTheme.titleMedium?.copyWith(
                            color: AppTheme.pureWhite,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Google Maps iframe placeholder
                  Container(
                    height: 300,
                    margin: EdgeInsets.symmetric(horizontal: 4.w),
                    decoration: BoxDecoration(
                      color: AppTheme.surfaceDark,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: AppTheme.softGray.withOpacity(0.3),
                        width: 1,
                      ),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Stack(
                        children: [
                          // Map placeholder - In web view, you would use webview_flutter or similar
                          Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.map_outlined,
                                  size: 80,
                                  color: AppTheme.softGray.withOpacity(0.5),
                                ),
                                SizedBox(height: 2.h),
                                Text(
                                  'Tap to open in Maps',
                                  style: theme.textTheme.bodyMedium?.copyWith(
                                    color: AppTheme.softGray,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          // Tap overlay
                          Material(
                            color: Colors.transparent,
                            child: InkWell(
                              onTap: () => _openMaps(context),
                              child: Container(),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.all(4.w),
                    child: SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: () => _openMaps(context),
                        icon: const Icon(Icons.navigation),
                        label: const Text('OPEN IN GOOGLE MAPS'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppTheme.brightPurple,
                          foregroundColor: AppTheme.pureWhite,
                          padding: EdgeInsets.symmetric(vertical: 2.h),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 4.h),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String content,
    required VoidCallback onTap,
    required String actionLabel,
  }) {
    final theme = Theme.of(context);

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.w),
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: AppTheme.cardDark,
        borderRadius: BorderRadius.circular(16),
        boxShadow: AppTheme.getCardShadow(),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(2.w),
                decoration: BoxDecoration(
                  color: AppTheme.brightPurple.withOpacity(0.2),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  icon,
                  color: AppTheme.brightPurple,
                  size: 24,
                ),
              ),
              SizedBox(width: 3.w),
              Text(
                title,
                style: theme.textTheme.titleMedium?.copyWith(
                  color: AppTheme.pureWhite,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          SizedBox(height: 2.h),
          Text(
            content,
            style: theme.textTheme.bodyLarge?.copyWith(
              color: AppTheme.softGray,
              height: 1.6,
            ),
          ),
          SizedBox(height: 2.h),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: onTap,
              style: OutlinedButton.styleFrom(
                side: BorderSide(color: AppTheme.brightPurple, width: 2),
                foregroundColor: AppTheme.brightPurple,
                padding: EdgeInsets.symmetric(vertical: 1.5.h),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text(
                actionLabel,
                style: theme.textTheme.labelLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _openMaps(BuildContext context) async {
    // Coordinates for Don Bosco Provincial House, Panbazar, Guwahati
    const latitude = 26.15434223334647;
    const longitude = 91.72397985718074;
    final url = Uri.parse('https://www.google.com/maps/search/?api=1&query=$latitude,$longitude');

    try {
      if (await canLaunchUrl(url)) {
        await launchUrl(url, mode: LaunchMode.externalApplication);
      } else {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Could not open maps')),
          );
        }
      }
    } catch (e) {
      debugPrint('Error opening maps: $e');
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: ${e.toString()}')),
        );
      }
    }
  }

  Future<void> _makeCall(BuildContext context, String phoneNumber) async {
    final url = Uri.parse('tel:$phoneNumber');

    try {
      if (await canLaunchUrl(url)) {
        await launchUrl(url);
      } else {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Could not make call')),
          );
        }
      }
    } catch (e) {
      debugPrint('Error making call: $e');
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: ${e.toString()}')),
        );
      }
    }
  }
}
