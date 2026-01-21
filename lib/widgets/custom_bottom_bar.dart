import 'package:flutter/material.dart';

/// Custom bottom navigation bar widget for the Salesian community app.
/// Implements the Bottom Tab Bar navigation pattern with Sacred Minimalism design.
///
/// This widget is parameterized and reusable - navigation logic should be handled
/// by the parent widget using the [currentIndex] and [onTap] callback.
class CustomBottomBar extends StatelessWidget {
  /// Current selected index of the bottom navigation bar
  final int currentIndex;

  /// Callback function when a navigation item is tapped
  final Function(int) onTap;

  const CustomBottomBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      decoration: BoxDecoration(
        color: theme.bottomNavigationBarTheme.backgroundColor,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 12,
            offset: const Offset(0, -4),
            spreadRadius: 0,
          ),
        ],
      ),
      child: SafeArea(
        child: BottomNavigationBar(
          currentIndex: currentIndex,
          onTap: onTap,
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.transparent,
          elevation: 0,
          selectedItemColor: theme.bottomNavigationBarTheme.selectedItemColor,
          unselectedItemColor:
              theme.bottomNavigationBarTheme.unselectedItemColor,
          selectedLabelStyle: theme.bottomNavigationBarTheme.selectedLabelStyle,
          unselectedLabelStyle:
              theme.bottomNavigationBarTheme.unselectedLabelStyle,
          selectedFontSize: 12,
          unselectedFontSize: 12,
          items: [
            BottomNavigationBarItem(
              icon: _buildIcon(Icons.home_outlined, false),
              activeIcon: _buildIcon(Icons.home, true),
              label: 'Home',
              tooltip:
                  'Dashboard hub - Central access point for all community content',
            ),
            BottomNavigationBarItem(
              icon: _buildIcon(Icons.article_outlined, false),
              activeIcon: _buildIcon(Icons.article, true),
              label: 'News',
              tooltip: 'News feed - Stay current with Salesian announcements',
            ),
            BottomNavigationBarItem(
              icon: _buildNotificationIcon(false),
              activeIcon: _buildNotificationIcon(true),
              label: 'Notifications',
              tooltip:
                  'Notification center - Immediate response to community communications',
            ),
            BottomNavigationBarItem(
              icon: _buildIcon(Icons.person_outline, false),
              activeIcon: _buildIcon(Icons.person, true),
              label: 'Profile',
              tooltip: 'User management - Personal spiritual journey tracking',
            ),
          ],
        ),
      ),
    );
  }

  /// Builds an icon with gentle micro-feedback animation
  Widget _buildIcon(IconData icon, bool isActive) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      curve: Curves.easeOut,
      padding: const EdgeInsets.all(4),
      child: Icon(icon, size: isActive ? 26 : 24),
    );
  }

  /// Builds notification icon with badge support
  Widget _buildNotificationIcon(bool isActive) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOut,
          padding: const EdgeInsets.all(4),
          child: Icon(
            isActive ? Icons.notifications : Icons.notifications_outlined,
            size: isActive ? 26 : 24,
          ),
        ),
        // Badge indicator can be conditionally shown by parent widget
        // This is a placeholder for the badge positioning
      ],
    );
  }
}
