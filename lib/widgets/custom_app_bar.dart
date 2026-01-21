import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Custom app bar widget for the Salesian community app.
/// Implements Sacred Minimalism design with transparent background and gradient support.
///
/// This widget provides a reusable app bar with consistent styling across the application.
class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  /// Title text to display in the app bar
  final String title;

  /// Optional leading widget (typically back button or menu icon)
  final Widget? leading;

  /// Optional list of action widgets (typically icons)
  final List<Widget>? actions;

  /// Whether to show gradient background (for hero sections)
  final bool showGradient;

  /// Whether to show elevation shadow
  final bool showElevation;

  /// Optional custom background color (overrides gradient)
  final Color? backgroundColor;

  /// Optional bottom widget (typically TabBar)
  final PreferredSizeWidget? bottom;

  const CustomAppBar({
    super.key,
    required this.title,
    this.leading,
    this.actions,
    this.showGradient = false,
    this.showElevation = false,
    this.backgroundColor,
    this.bottom,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      decoration: _buildDecoration(theme),
      child: AppBar(
        title: Text(
          title,
          style: GoogleFonts.inter(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: theme.appBarTheme.foregroundColor,
            letterSpacing: 0.15,
          ),
        ),
        leading: leading,
        actions: actions,
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
        bottom: bottom,
        iconTheme: IconThemeData(
          color: theme.appBarTheme.foregroundColor,
          size: 24,
        ),
      ),
    );
  }

  /// Builds decoration for app bar background
  BoxDecoration _buildDecoration(ThemeData theme) {
    if (backgroundColor != null) {
      return BoxDecoration(
        color: backgroundColor,
        boxShadow: showElevation ? _buildShadow() : null,
      );
    }

    if (showGradient) {
      return BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF1a1a2e), // primaryNavy
            Color(0xFF16213e), // secondaryPurple
          ],
          stops: [0.0, 1.0],
        ),
        boxShadow: showElevation ? _buildShadow() : null,
      );
    }

    return BoxDecoration(
      color: theme.appBarTheme.backgroundColor ?? Colors.transparent,
      boxShadow: showElevation ? _buildShadow() : null,
    );
  }

  /// Builds gentle shadow for elevated app bar
  List<BoxShadow> _buildShadow() {
    return [
      BoxShadow(
        color: Colors.black.withValues(alpha: 0.08),
        blurRadius: 8,
        offset: const Offset(0, 2),
        spreadRadius: 0,
      ),
    ];
  }

  @override
  Size get preferredSize =>
      Size.fromHeight(kToolbarHeight + (bottom?.preferredSize.height ?? 0.0));
}

/// Variant of CustomAppBar with search functionality
class CustomSearchAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  /// Hint text for search field
  final String hintText;

  /// Callback when search text changes
  final ValueChanged<String>? onSearchChanged;

  /// Optional leading widget
  final Widget? leading;

  /// Optional list of action widgets
  final List<Widget>? actions;

  /// Whether to auto-focus the search field
  final bool autoFocus;

  const CustomSearchAppBar({
    super.key,
    this.hintText = 'Search...',
    this.onSearchChanged,
    this.leading,
    this.actions,
    this.autoFocus = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return AppBar(
      backgroundColor: theme.appBarTheme.backgroundColor,
      elevation: 0,
      leading: leading,
      title: Container(
        height: 44,
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(12),
        ),
        child: TextField(
          autofocus: autoFocus,
          onChanged: onSearchChanged,
          style: GoogleFonts.inter(
            fontSize: 16,
            fontWeight: FontWeight.w400,
            color: theme.colorScheme.onSurface,
          ),
          decoration: InputDecoration(
            hintText: hintText,
            hintStyle: GoogleFonts.inter(
              fontSize: 16,
              fontWeight: FontWeight.w400,
              color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
            ),
            prefixIcon: Icon(
              Icons.search,
              color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
              size: 22,
            ),
            border: InputBorder.none,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 10,
            ),
          ),
        ),
      ),
      actions: actions,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
