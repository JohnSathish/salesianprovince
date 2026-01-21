import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import '../../widgets/custom_icon_widget.dart';
import './widgets/profile_action_button_widget.dart';
import './widgets/profile_header_widget.dart';
import './widgets/profile_list_item_widget.dart';
import './widgets/profile_section_widget.dart';
import './widgets/profile_toggle_item_widget.dart';

/// Profile Screen for user account management and app preferences
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  // Mock user data
  final Map<String, dynamic> userData = {
    "name": "Fr. John D'Souza",
    "role": "Provincial Superior",
    "avatar":
        "https://img.rocket.new/generatedImages/rocket_gen_img_1f6c7fda4-1767994217324.png",
    "email": "fr.john.dsouza@salesianprovince.org",
    "phone": "+91 98765 43210",
    "diocese": "Archdiocese of Guwahati",
    "community": "Don Bosco Provincial House",
  };

  // Settings state
  bool pushNotificationsEnabled = true;
  bool emailNotificationsEnabled = true;
  bool birthdayRemindersEnabled = true;
  bool eventRemindersEnabled = true;
  bool darkThemeEnabled = true;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      children: [
        // Profile Header
        ProfileHeaderWidget(
          userName: userData["name"] as String,
          userRole: userData["role"] as String,
          avatarUrl: userData["avatar"] as String,
          onEditAvatar: _handleEditAvatar,
          onEditProfile: _handleEditProfile,
        ),

        // Scrollable Content
        Expanded(
          child: SingleChildScrollView(
            physics: BouncingScrollPhysics(),
            child: Column(
              children: [
                SizedBox(height: 2.h),

                // Personal Information Section
                ProfileSectionWidget(
                  title: "Personal Information",
                  children: [
                    ProfileListItemWidget(
                      iconName: 'email',
                      title: "Email",
                      subtitle: userData["email"] as String,
                      onTap: () => _handleEditField("Email"),
                    ),
                    ProfileListItemWidget(
                      iconName: 'phone',
                      title: "Phone",
                      subtitle: userData["phone"] as String,
                      onTap: () => _handleEditField("Phone"),
                    ),
                    ProfileListItemWidget(
                      iconName: 'church',
                      title: "Diocese",
                      subtitle: userData["diocese"] as String,
                      onTap: () => _handleEditField("Diocese"),
                    ),
                    ProfileListItemWidget(
                      iconName: 'home',
                      title: "Community",
                      subtitle: userData["community"] as String,
                      onTap: () => _handleEditField("Community"),
                      showDivider: false,
                    ),
                  ],
                ),

                SizedBox(height: 1.h),

                // App Settings Section
                ProfileSectionWidget(
                  title: "App Settings",
                  children: [
                    ProfileToggleItemWidget(
                      iconName: 'notifications',
                      title: "Push Notifications",
                      subtitle: "Receive notifications on your device",
                      value: pushNotificationsEnabled,
                      onChanged: (value) {
                        setState(() => pushNotificationsEnabled = value);
                        _showSuccessMessage(
                          "Push notifications ${value ? 'enabled' : 'disabled'}",
                        );
                      },
                    ),
                    ProfileToggleItemWidget(
                      iconName: 'email',
                      title: "Email Notifications",
                      subtitle: "Receive updates via email",
                      value: emailNotificationsEnabled,
                      onChanged: (value) {
                        setState(() => emailNotificationsEnabled = value);
                        _showSuccessMessage(
                          "Email notifications ${value ? 'enabled' : 'disabled'}",
                        );
                      },
                    ),
                    ProfileToggleItemWidget(
                      iconName: 'cake',
                      title: "Birthday Reminders",
                      subtitle: "Get notified about birthdays",
                      value: birthdayRemindersEnabled,
                      onChanged: (value) {
                        setState(() => birthdayRemindersEnabled = value);
                        _showSuccessMessage(
                          "Birthday reminders ${value ? 'enabled' : 'disabled'}",
                        );
                      },
                    ),
                    ProfileToggleItemWidget(
                      iconName: 'event',
                      title: "Event Reminders",
                      subtitle: "Get notified about upcoming events",
                      value: eventRemindersEnabled,
                      onChanged: (value) {
                        setState(() => eventRemindersEnabled = value);
                        _showSuccessMessage(
                          "Event reminders ${value ? 'enabled' : 'disabled'}",
                        );
                      },
                    ),
                    ProfileToggleItemWidget(
                      iconName: 'dark_mode',
                      title: "Dark Theme",
                      subtitle: "Use dark theme throughout the app",
                      value: darkThemeEnabled,
                      onChanged: (value) {
                        setState(() => darkThemeEnabled = value);
                        _showSuccessMessage(
                          "Theme ${value ? 'dark' : 'light'} mode activated",
                        );
                      },
                      showDivider: false,
                    ),
                  ],
                ),

                SizedBox(height: 1.h),

                // About Section
                ProfileSectionWidget(
                  title: "About",
                  children: [
                    ProfileListItemWidget(
                      iconName: 'info',
                      title: "App Version",
                      subtitle: "1.0.0 (Build 1)",
                      onTap: null,
                    ),
                    ProfileListItemWidget(
                      iconName: 'description',
                      title: "Terms of Service",
                      onTap: () => _handleNavigateToTerms(),
                    ),
                    ProfileListItemWidget(
                      iconName: 'privacy_tip',
                      title: "Privacy Policy",
                      onTap: () => _handleNavigateToPrivacy(),
                    ),
                    ProfileListItemWidget(
                      iconName: 'support',
                      title: "Contact Support",
                      subtitle: "Get help with the app",
                      onTap: () => _handleContactSupport(),
                      showDivider: false,
                    ),
                  ],
                ),

                SizedBox(height: 2.h),

                // Quick Actions
                ProfileActionButtonWidget(
                  iconName: 'download',
                  title: "Export My Data",
                  onTap: _handleExportData,
                ),

                ProfileActionButtonWidget(
                  iconName: 'logout',
                  title: "Logout",
                  onTap: _handleLogout,
                ),

                ProfileActionButtonWidget(
                  iconName: 'delete',
                  title: "Delete Account",
                  onTap: _handleDeleteAccount,
                  isDestructive: true,
                ),

                SizedBox(height: 3.h),
              ],
            ),
          ),
        ),
      ],
    );
  }

  void _handleEditAvatar() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Color(0xFF252541),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Container(
        padding: EdgeInsets.all(5.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 12.w,
              height: 0.5.h,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            SizedBox(height: 3.h),
            Text(
              "Change Profile Photo",
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(color: Colors.white),
            ),
            SizedBox(height: 3.h),
            ListTile(
              leading: CustomIconWidget(
                iconName: 'camera_alt',
                color: Color(0xFF8b5cf6),
                size: 6.w,
              ),
              title: Text(
                "Take Photo",
                style: Theme.of(
                  context,
                ).textTheme.bodyLarge?.copyWith(color: Colors.white),
              ),
              onTap: () {
                Navigator.pop(context);
                Navigator.of(context, rootNavigator: true).pushNamed('/profile-update-screen');
              },
            ),
            ListTile(
              leading: CustomIconWidget(
                iconName: 'photo_library',
                color: Color(0xFF8b5cf6),
                size: 6.w,
              ),
              title: Text(
                "Choose from Gallery",
                style: Theme.of(
                  context,
                ).textTheme.bodyLarge?.copyWith(color: Colors.white),
              ),
              onTap: () {
                Navigator.pop(context);
                Navigator.of(context, rootNavigator: true).pushNamed('/profile-update-screen');
              },
            ),
            SizedBox(height: 2.h),
          ],
        ),
      ),
    );
  }

  void _handleEditProfile() {
    Navigator.of(context, rootNavigator: true).pushNamed('/profile-update-screen');
  }

  void _handleEditField(String fieldName) {
    _showSuccessMessage("$fieldName editing will be implemented");
  }

  void _handleNavigateToTerms() {
    Navigator.of(context, rootNavigator: true).pushNamed('/pdf-viewer-screen');
  }

  void _handleNavigateToPrivacy() {
    Navigator.of(context, rootNavigator: true).pushNamed('/pdf-viewer-screen');
  }

  void _handleContactSupport() {
    _showSuccessMessage("Support contact options will be displayed");
  }

  void _handleExportData() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Color(0xFF252541),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(
          "Export Data",
          style: Theme.of(
            context,
          ).textTheme.titleLarge?.copyWith(color: Colors.white),
        ),
        content: Text(
          "Your data will be exported as a PDF file and saved to your device.",
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: Colors.white.withValues(alpha: 0.7),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              "Cancel",
              style: TextStyle(color: Colors.white.withValues(alpha: 0.6)),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              _showSuccessMessage("Data export started");
            },
            style: ElevatedButton.styleFrom(backgroundColor: Color(0xFF8b5cf6)),
            child: Text("Export"),
          ),
        ],
      ),
    );
  }

  void _handleLogout() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Color(0xFF252541),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(
          "Logout",
          style: Theme.of(
            context,
          ).textTheme.titleLarge?.copyWith(color: Colors.white),
        ),
        content: Text(
          "Are you sure you want to logout from your account?",
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: Colors.white.withValues(alpha: 0.7),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              "Cancel",
              style: TextStyle(color: Colors.white.withValues(alpha: 0.6)),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.of(
                context,
                rootNavigator: true,
              ).pushNamedAndRemoveUntil('/splash-screen', (route) => false);
            },
            style: ElevatedButton.styleFrom(backgroundColor: Color(0xFF8b5cf6)),
            child: Text("Logout"),
          ),
        ],
      ),
    );
  }

  void _handleDeleteAccount() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Color(0xFF252541),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(
          "Delete Account",
          style: Theme.of(
            context,
          ).textTheme.titleLarge?.copyWith(color: Color(0xFFef4444)),
        ),
        content: Text(
          "This action cannot be undone. All your data will be permanently deleted.",
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: Colors.white.withValues(alpha: 0.7),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              "Cancel",
              style: TextStyle(color: Colors.white.withValues(alpha: 0.6)),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              _showSuccessMessage("Account deletion process initiated");
            },
            style: ElevatedButton.styleFrom(backgroundColor: Color(0xFFef4444)),
            child: Text("Delete"),
          ),
        ],
      ),
    );
  }

  void _showSuccessMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Color(0xFF10b981),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        margin: EdgeInsets.all(4.w),
      ),
    );
  }
}
