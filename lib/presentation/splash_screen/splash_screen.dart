import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import '../../widgets/custom_image_widget.dart';

/// Splash Screen provides branded launch experience while initializing services
/// and determining user navigation path.
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _initializeAnimations();
    _initializeApp();
  }

  /// Initialize scale and fade animations for logo
  void _initializeAnimations() {
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );

    _scaleAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOutCubic),
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeIn),
    );

    _animationController.forward();
  }

  /// Initialize app services and navigate to appropriate screen
  Future<void> _initializeApp() async {
    try {
      // Simulate initialization tasks
      await Future.wait([
        _checkAuthentication(),
        _loadUserPreferences(),
        _fetchEssentialConfig(),
        _prepareCachedContent(),
        Future.delayed(const Duration(seconds: 2)),
      ]);

      // Navigate to home screen after initialization
      if (mounted) {
        Navigator.of(
          context,
          rootNavigator: true,
        ).pushReplacementNamed('/home-screen');
      }
    } catch (e) {
      // Handle initialization errors
      if (mounted) {
        _showRetryOption();
      }
    }
  }

  /// Check user authentication status
  Future<void> _checkAuthentication() async {
    await Future.delayed(const Duration(milliseconds: 500));
    // Authentication check logic here
  }

  /// Load user preferences from local storage
  Future<void> _loadUserPreferences() async {
    await Future.delayed(const Duration(milliseconds: 300));
    // Load preferences logic here
  }

  /// Fetch essential configuration data
  Future<void> _fetchEssentialConfig() async {
    await Future.delayed(const Duration(milliseconds: 400));
    // Fetch config logic here
  }

  /// Prepare cached content for offline access
  Future<void> _prepareCachedContent() async {
    await Future.delayed(const Duration(milliseconds: 600));
    // Cache preparation logic here
  }

  /// Show retry option if initialization fails
  void _showRetryOption() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: Text(
          'Connection Error',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        content: Text(
          'Unable to initialize the app. Please check your internet connection and try again.',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              _initializeApp();
            },
            child: const Text('Retry'),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              theme.colorScheme.primary.withValues(alpha: 0.95),
              theme.colorScheme.secondary,
            ],
            stops: const [0.0, 1.0],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Animated logo with scale and fade effect
                AnimatedBuilder(
                  animation: _animationController,
                  builder: (context, child) {
                    return Transform.scale(
                      scale: _scaleAnimation.value,
                      child: Opacity(
                        opacity: _fadeAnimation.value,
                        child: child,
                      ),
                    );
                  },
                  child: Container(
                    width: 180.w,
                    height: 180.w,
                    decoration: BoxDecoration(
                      color: theme.colorScheme.surface.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(24.w),
                    ),
                    child: Center(
                      child: CustomImageWidget(
                        imageUrl:
                            'https://images.unsplash.com/photo-1438232992991-995b7058bbb3?w=400',
                        width: 140.w,
                        height: 140.w,
                        fit: BoxFit.contain,
                        semanticLabel:
                            'Salesian Province logo featuring Mary and child iconography with religious symbolism',
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 8.h),
                // App title
                Text(
                  'Salesian Province',
                  style: theme.textTheme.headlineMedium?.copyWith(
                    color: theme.colorScheme.onPrimary,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.5,
                  ),
                ),
                SizedBox(height: 1.h),
                Text(
                  'Mary Help of Christians, Guwahati',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onPrimary.withValues(alpha: 0.8),
                    letterSpacing: 0.3,
                  ),
                ),
                SizedBox(height: 12.h),
                // Loading indicator
                SizedBox(
                  width: 40.w,
                  height: 40.w,
                  child: CircularProgressIndicator(
                    strokeWidth: 3,
                    valueColor: AlwaysStoppedAnimation<Color>(
                      theme.colorScheme.onPrimary.withValues(alpha: 0.7),
                    ),
                  ),
                ),
                SizedBox(height: 2.h),
                Text(
                  'Initializing...',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onPrimary.withValues(alpha: 0.6),
                    letterSpacing: 0.5,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
